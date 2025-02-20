From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Thu, 20 Feb 2025 23:34:52 +0000
Message-ID: <358856.rc1964500495@nixpkgs.nixlore.dev>
In-Reply-To: <358856.rc1962081120@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev> <358856.rc1962081120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#discussion_r1964500495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = lib.optional (!withGoolm) olm;
> +  tags = lib.optional withGoolm "goolm";
> +
> +  passthru.updateScript = nix-update-script { };
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +

In practice, this is the convention followed by an overwhelming majority of packages in derivations (`rg -A 10 passthru pkgs/`).
[Here is an example of occurrence in the documentation](https://nixos.org/manual/nixpkgs/unstable/#pkg-config-writing-packages).

Having said that, you are right that it is not an official rule, and you technically have the freedom to do whatever you feel like. I won't block this PR for such a reason.

Now, I review several dozens of PRs every day, and I thus tend to chase all the friction points I can identify.
Homogeneous conventions help, at scale, the review process.
This is nothing more than my take on this. Other maintainers might disagree.

Please pick whatever solution you prefer (changing it or not) and mark this comment as resolved.
Both are fine to me.
I will merge afterward as the PR looks ready otherwise.
