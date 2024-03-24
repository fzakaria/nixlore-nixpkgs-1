From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Sun, 24 Mar 2024 18:34:32 +0000
Message-ID: <296950.rc1536877132@nixpkgs.nixlore.dev>
In-Reply-To: <296950.patch.82abe746cf3c@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.patch.82abe746cf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1536877132
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libvlc
> +    openssl
> +  ];
> +
> +  strictDeps = true;
> +
> +  postFixup = ''
> +    # It's a library, should not have a desktop file

```suggestion
  # It's a library, should not have a desktop file
  postFixup = ''
```

This is a bit convoluted, but that's it:

The string inside `postFixup` is passed as a shell script to the inferior Bash process. It includes the comment.

If, by any reason, you need to update or reword the comment, the shell script checksum will change despite it being conceptually identical. 
And that change will trigger a rebuild.

So, it's better to put the comments outside the script.
