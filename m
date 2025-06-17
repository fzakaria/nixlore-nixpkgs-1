From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Tue, 17 Jun 2025 22:56:39 +0000
Message-ID: <373273.c2982057528@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2982057528
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vaisakhkm2625 This invocation:
> ```bash
> GBM_BACKENDS_PATH="$(nix build --no-link --print-out-paths nixpkgs\#mesa.drivers)/lib/gbm"
> ./result/bin/niri
> ```

probably isn't doing what you want. you are setting `GBM_BACKENDS_PATH` as a bash variable, and then invoking niri on the next line.

Try this:

```bash
GBM_BACKENDS_PATH="$(nix build --no-link --print-out-paths nixpkgs#mesa.drivers)/lib/gbm" ./result/bin/niri
```

With the command invocation on the same line, the variable will actually be passed to the child process as an environment variable.

Alternatively:

```bash
export GBM_BACKENDS_PATH="$(nix build --no-link --print-out-paths nixpkgs#mesa.drivers)/lib/gbm"
./result/bin/niri
```

adding `export` before a bash variable will also cause it to be passed to all *subsequent* commands as an environment variable.
