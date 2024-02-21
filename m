From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chromium
Date: Wed, 21 Feb 2024 15:11:31 +0000
Message-ID: <290446.c1956887591@nixpkgs.nixlore.dev>
In-Reply-To: <290446@nixpkgs.nixlore.dev>
References: <290446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290446#issuecomment-1956887591
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ungoogled` flag you are trying to override is internal to the build system. Please use

```nix
environment.systemPackages = with pkgs; [
  ungoogled-chromium
  ...
];
```

instead.
