From: "Alipoodle" <Alipoodle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Thu, 06 Jun 2024 18:43:47 +0000
Message-ID: <317309.rc1630041967@nixpkgs.nixlore.dev>
In-Reply-To: <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1630041967
X-GitHub-Login: Alipoodle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ];
> +    startupNotify = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    asar
> +    binutils
> +    electron_30

[Disclaimer, I know very little about Linux Application building / NixOS as a whole so stop me if I'm being 100% an idiot]
 
This version of the application is on v29 of Electron and not v30?
We've tested and delayed our release of using v30 as there has been a number of issues with YTMDesktop on v30 due to the usage of bits which recently have been marked for deprecation. Otherwise there were a few things which entirely weren't working.

Closing the application on Windows at least prompts you to with the Navigation away.
You can see the commit reverting back to v29 here: https://github.com/ytmdesktop/ytmdesktop/commit/6da08757645dd894fab585ae3f4aa73cc9b60ec2
