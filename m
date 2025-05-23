From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Fri, 23 May 2025 00:24:00 +0000
Message-ID: <409458.rc2103598685@nixpkgs.nixlore.dev>
In-Reply-To: <409458.rc2103116805@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.rc2103116805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2103598685
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      changelog = "https://github.com/wordfence/wordfence-cli/releases";
> +      license = licenses.gpl3;
> +      maintainers = with maintainers; [
> +        am-on
> +      ];
> +      platforms = [
> +        "x86_64-linux"
> +      ];

The limiting factor is platforms of `hyperscan`. 

- `pcre` platforms:
  - aarch64-darwin
  - aarch64-linux
  - i686-linux
  - x86_64-darwin
  - x86_64-linux
 - `hyperscan` platforms:
   - x86_64-darwin
   - x86_64-linux 

`pcre` is required for `malware scan` command, `hyperscan` (used as a faster alternative to `pcre`) could be made optional and then all platforms from `pcre` could be supported. 

I wanted to keep it simple for start as I am not experienced with packaging. 

Will try to tackle it when I have time. Thank you for all the tips and help!
