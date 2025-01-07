From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: init at 1.9.1
Date: Tue, 07 Jan 2025 15:32:45 +0000
Message-ID: <371658.rc1905635672@nixpkgs.nixlore.dev>
In-Reply-To: <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev> <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658#discussion_r1905635672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = version;
> +    hash = "sha256-BYCRqb27QWOo74w3O6tfZGEDF3UInsgshsIm9uxOm+8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace index.php \
> +      --replace "define('ENVIRONMENT', 'development');" "define('ENVIRONMENT', 'production');"
> +  '';

Doesn't upstream provide some official installation mechanism handling this?
