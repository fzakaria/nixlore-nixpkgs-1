From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: init at 1.9.1
Date: Sun, 12 Jan 2025 17:32:46 +0000
Message-ID: <371658.rc1912498476@nixpkgs.nixlore.dev>
In-Reply-To: <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev> <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658#discussion_r1912498476
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    tag = version;
> +    hash = "sha256-BYCRqb27QWOo74w3O6tfZGEDF3UInsgshsIm9uxOm+8=";
> +  };
> +
> +  installPhase = ''
> +    cp -R . $out
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    cp -R . $out
    runHook postInstall
  '';
```
