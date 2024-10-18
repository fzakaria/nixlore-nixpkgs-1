From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_8: fix build
Date: Fri, 18 Oct 2024 08:56:11 +0000
Message-ID: <348477.rc1806141334@nixpkgs.nixlore.dev>
In-Reply-To: <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
References: <348477@nixpkgs.nixlore.dev> <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348477#discussion_r1806141334
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
> @@ -44,6 +45,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "swig";
> +    repo = "swig";
> +    rev = "rel-${version}";
> +    sha256 = "1wyffskbkzj5zyhjnnpip80xzsjcr3p0q5486z3wdwabnysnhn8n";
> +  };
> +})).override
> +  { pcre2 = pcre; });

Aish, swig3 was just dropped in https://github.com/NixOS/nixpkgs/commit/bfab6b0f8386 (https://github.com/NixOS/nixpkgs/pull/341384) . How did you conclude that swig3 is needed? I just built it locally without this swig3 commit.
