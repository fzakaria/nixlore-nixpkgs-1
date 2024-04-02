From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-notify: init at 0-unstable-2024-03-19
Date: Tue, 02 Apr 2024 18:04:02 +0000
Message-ID: <299557.rc1548337752@nixpkgs.nixlore.dev>
In-Reply-To: <299557.patch.1a1bfe085781@nixpkgs.nixlore.dev>
References: <299557@nixpkgs.nixlore.dev> <299557.patch.1a1bfe085781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299557#discussion_r1548337752
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-notify/package.nix b/pkgs/by-name/gh/gh-notify/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -D -m755 "gh-notify" "$out/bin/gh-notify"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/gh-notify" --prefix PATH : "${lib.makeBinPath [ fzf python3 ]}"

```suggestion
    wrapProgram "$out/bin/gh-notify" --prefix PATH : "${lib.makeBinPath [ fzf python3 gh ]}"
```

Do you think gh should be added here?
Or
Should it be also considered a standalone command, or only available as a plugin for gh?

Also `delta` and `bat` serves as optional highlight pager in https://github.com/meiji163/gh-notify/blob/0d8fa377d79cfef0f66d2f03a5921a5e598e6807/gh-notify#L268. We'd better defaulting to one of them, and add an option providing the other or not providing it at all.
