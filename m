From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 27 Oct 2025 14:40:00 +0000
Message-ID: <396451.rc2465947333@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2465719488@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2465719488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2465947333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -0,0 +1,12 @@
> [...]
> +# instead of adding ignore comments. Note that zizmor cannot ignore by line-within-a-string, so
> +# there are some ignore items that encompass multiple problems within one `run` block. An issue
> +# tracking this is at https://github.com/woodruffw/zizmor/issues/648.
> +#
> +# For more info, see the documentation: https://woodruffw.github.io/zizmor/usage/#ignoring-results
> +
> +rules:
> +  dangerous-triggers:

We decided to disable it globally in https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2031763901. The exclusion list was almost every workflow file back then - so there was really no point in doing it differently.

This is different by now - since we rely much more on re-usable workflows which are triggered in a single parent workflow. Still, we have `pull_request_target` 4x, and `pull_request` only a single time. The latter is an *exception* for a very specific use-case.

Due to the way that the workflows are structured:
- New jobs will not be added in new workflow files, so people are not going to write new triggers the majority of time. When they do, they are likely implementing something that *needs* permissions, because it's something outside the regular PR workflow - which means it's some kind of automation. But even for more automation, it's unlikely that anyone will actually write a new workflow with `pull_request_target` or `pull_request`.
- Contributors to those files will need to know that they are actually in a `pull_request_target` context - despite this trigger being written in a separate file. So they can't really tell from the `on:` part of the workflow file they are in anyway, due to those re-usable workflows. Also, these workflows are designed to be run in *both* triggers, depending on the parent workflow.

> a thing we actually got pwned by

Again, no. We were **not** pwned by using this trigger. We were pwned by using it wrong. The idea of marking this trigger "dangerous" is kinda stupid to begin with. If you were to never use this kind of trigger, then, sure, you have fewer risks. But also, you can't make use of any secrets or elevated permissions in CI. So once you start putting secrets into GHA configuration, you'll have to start thinking about this. Is putting secrets in via GHA's configuration specifically designed for that considered "bad practice"? I don't think so.

---

I won't oppose somebody changing this to put these comments in these 4 places - but I'll also say that this won't make any meaningful difference for security. If you feel better when removing this global option, but adding individual disable comments - then I'm afraid you are not seeing the real threats that we have to deal with for CI: Injection and running untrusted code. These are *far* more likely to mess up.
