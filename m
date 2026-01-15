From: "emiliobarradas" <emiliobarradas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Thu, 15 Jan 2026 05:23:07 +0000
Message-ID: <342187.rc2693036354@nixpkgs.nixlore.dev>
In-Reply-To: <342187.rc2671546419@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.rc2671546419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r2693036354
X-GitHub-Login: emiliobarradas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ninjabrain1";
> +    repo = "Ninjabrain-Bot";
> +    tag = version;
> +    hash = "sha256-r8TpL3VLf2QHwFS+DdjxgxyuZu167fP6/lN7a8e9opM=";
> +  };
> +
> +  doCheck = false;

I don't recall why I included that, but I do see that one test is failing on 1.5.1. It has since been fixed upstream, but a new version has not been released since then. I've included a patch with the upstream fix: https://github.com/Ninjabrain1/Ninjabrain-Bot/commit/efcc0ec. I'm not sure if this is the idiomatic way of handling test failures, so let me know if we should try something else.
