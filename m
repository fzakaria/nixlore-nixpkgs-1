From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Tue, 22 Oct 2024 02:17:13 +0000
Message-ID: <342933.rc1809753237@nixpkgs.nixlore.dev>
In-Reply-To: <342933.rc1808072184@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.rc1808072184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1809753237
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rime-data
> +    rm -rf ./others
> +    cp -r ./* $out/share/rime-data

> if users want to use multiple input schemas simultaneously, or switch between them. Users will effectively have to choose between default.yaml from one of the schemas.

How do you **choose** **one** `default.yaml` from many schemas?  If you mean something like this, it actually **merges** **two** yaml files: `default.yaml` and `rime_ice_suggestion.yaml`.

```yaml
# ~/.config/ibus/rime/default.custom.yaml
patch:
  __include: rime_ice_suggestion:/
```

Even if merging two files results in a working `default.yaml`, it is not a good user experience to have to write `__include: some_unknown_name:/` in `default.custom.yaml`.

---

IMHO, it is impossible to avoid file name collisions between schemas at distribution level.  It has to be done by users by setting `rimeDataPkgs` to a desired **ordered** list.

I suggest we merge this PR as is without any attempts to avoid collision.  WDYH?
