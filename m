From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Fri, 17 May 2024 19:01:19 +0000
Message-ID: <310158.rc1605436435@nixpkgs.nixlore.dev>
In-Reply-To: <310158.rc1594822510@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev> <310158.rc1594822510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#discussion_r1605436435
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "kxxt";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-HQTNYReJkfiqS05APtLAUf9dnnPYTzF0ratd5QKv+8w=";
> +  };
> +
> +  checkFlags = [
> +    "--skip=cli::test::log_mode_without_args_works" # `Permission denied` (maybe needs root?)

I would be surprised if `CAP_SYS_PTRACE` was available in the build sandbox.

Because `CAP_SYS_PTRACE` allows tracing arbitrary processes; I expect that tracing your own children would be allowed.
