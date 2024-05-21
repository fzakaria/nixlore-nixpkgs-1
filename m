From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Tue, 21 May 2024 00:11:57 +0000
Message-ID: <313173.rc1607422023@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607418619@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607418619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607422023
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -50,14 +50,7 @@ in
> [...]
> -      wxGTK = wxGTK32;
> -      parallelBuild = true;
> -      autoconf = buildPackages.autoconf269;
> -      exdocSupport = true;
> -      exdoc = self.packages.erlang_26.ex_doc;
> -      inherit wxSupport systemdSupport;
> -    };
> +    erlang_27-rc3 = self.interpreters.erlang_27;

I legit have no idea what you want here. I don't want to touch the `erlang` tag. At the end of this, I only want `erlang_27` to be initialized. This is why I am mega confused. I want to **only**

- add `erlang_27`
- remove `erlang_27-rc3`

Updating the erlang tag requires me to add all of these

```
      erlang = self.interpreters.${self.latestVersion};
      erlang_odbc = self.interpreters."${self.latestVersion}_odbc";
      erlang_javac = self.interpreters."${self.latestVersion}_javac";
      erlang_odbc_javac = self.interpreters."${self.latestVersion}_odbc_javac";
```

which I also **don't** want to do because I don't understand their existence.
