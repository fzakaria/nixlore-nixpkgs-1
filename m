From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libedgetpu: init at 0-unstable-2024-03-14
Date: Tue, 24 Sep 2024 09:24:25 +0000
Message-ID: <343786.rc1772983871@nixpkgs.nixlore.dev>
In-Reply-To: <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
References: <343786@nixpkgs.nixlore.dev> <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343786#discussion_r1772983871
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/google-coral/libedgetpu";
> +    description = "Userspace level runtime driver for Coral devices";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ frenetic00 ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/google-coral/libedgetpu";
    description = "Userspace level runtime driver for Coral devices";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ frenetic00 ];
    platforms = lib.platforms.linux;
  };
```
