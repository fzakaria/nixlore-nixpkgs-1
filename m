From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 20 Dec 2023 02:32:04 +0000
Message-ID: <272865.r1789939384@nixpkgs.nixlore.dev>
In-Reply-To: <272865@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#pullrequestreview-1789939384
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The descriptions of a lot of the TLS options reference direct Bacula config attributes, which requires the user to look up the module source code to figure out what is going on.
Since the TLS submodule is used in 2 modules, i would introduce a function argument `submodulePath` or something, that then is used in the option descriptions to directly reference the relevant NixOS options instead of Bacula config attributes.
Something like:
```nix
tlsOptions = submodulePath: {...}: {
  someOption = mkOption {
    description = ''
      Will have no effect if `${submodulePath}.someOtherOption` is set to `true`.
    '';
  };
}:
```

I asked on matrix about multiline module descriptions, and while there is no official convention, it is recommended to use at most [one sentence per line](https://nix.dev/contributing/documentation/style-guide#one-line-per-sentence), and semantic line feeds on long sentences. This is what the documentation team uses. So maybe reformat that accordingly.
