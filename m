From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 04 Mar 2025 17:58:52 +0000
Message-ID: <367229.c2698478705@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2698478705
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question related to the flag `usePython`. That flag is enabled by default and increase the size of the closure:

```
❯ nix build .#fish -o result-fish-with-python
❯ nix path-info -Sh ./result-fish-with-python
/nix/store/j2i1z3mcz8fgwsrqbvmg45rryjd3dn4n-fish-4.0.0   236.9 MiB
❯ micro pkgs/by-name/fi/fish/package.nix
❯ nix build .#fish -o result-fish-without-python
❯ nix path-info -Sh ./result-fish-without-python
/nix/store/dgjrzc8f48vm20jp20h5r98mzyz2dzby-fish-4.0.0   112.2 MiB
```

Don't you think that we should have two versions of Fish? One version that would be bare minimal, and one full version including Python?

Let's continue the discussion in https://github.com/NixOS/nixpkgs/pull/387070
