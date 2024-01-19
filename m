From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trueseeing: fix build
Date: Fri, 19 Jan 2024 09:23:50 +0000
Message-ID: <281455.rc1458647187@nixpkgs.nixlore.dev>
In-Reply-To: <281455.rc1455500497@nixpkgs.nixlore.dev>
References: <281455@nixpkgs.nixlore.dev> <281455.rc1455500497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281455#discussion_r1458647187
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/trueseeing/default.nix b/pkgs/tools/security/trueseeing/default.nix
> @@ -15,22 +15,20 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = with python3.pkgs; [
>      attrs
> -    ipython
>      jinja2
>      lxml
>      pypubsub
>      pyyaml
> +    termcolor

Upstream has agreed to make a new release : https://github.com/alterakey/trueseeing/pull/358#issuecomment-1899651561

I will let you PR an update if you wish, yes it will break eventually, but I prefer to have it clean upstream than lax in the nix package, now I don't know if it's the best choice.

@fabaff do you have any input on this ?
