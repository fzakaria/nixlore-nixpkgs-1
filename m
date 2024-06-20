From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 12:46:53 +0000
Message-ID: <321076.c2180583965@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2180583965
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, we could control all optional deps using another option `enableOptional`, for example, which can disable them all at once, but this won't work if you also want to enable specific ones.

In that case, you'd need to pass them with `extraPackages`:

```nix
yazi.override {
  enableOptional = false;
  extraPackages = [ jq fd rg ];
}
```

The UX of `"all on, few off"` is better to me as it's more realistic to disable what you don't need, for example:

```nix
yazi.override {
  # I don't like PDF and Archive previews
  withPoppler = false;
  withUnar = false;
}
```

However, if you'd like to discuss this further, I believe we can do so in a new PR.
