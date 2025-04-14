From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-runner: 1.6.1 -> 1.8.0
Date: Mon, 14 Apr 2025 20:29:49 +0000
Message-ID: <398130.rc2042883794@nixpkgs.nixlore.dev>
In-Reply-To: <398130.rc2042803026@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev> <398130.rc2042803026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130#discussion_r2042883794
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-runner/update.sh b/pkgs/by-name/vs/vscode-runner/update.sh
> @@ -0,0 +1,36 @@
> [...]
> +NIXPKGS_DIR="$PWD"
> +
> +# Get latest version number from GitHub
> +version="$(
> +  list-git-tags --url=https://github.com/Merrit/vscode-runner |
> +    rg '^v(.*)' -r '$1' |
> +    sort --version-sort |
> +    tail -n1

I like that this relies on Github to tell the latest version. Looking at the `protoc-gen-dart` package, the releases in their source repo seem more cluttered, which might explain this approach. But not sure of course.

Since I do like the suggested approach more, I'll rewrite it that way.
