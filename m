From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-network: init at 0.33.0
Date: Wed, 21 Aug 2024 09:19:51 +0000
Message-ID: <336136.r2250226906@nixpkgs.nixlore.dev>
In-Reply-To: <336136@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136#pullrequestreview-2250226906
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Also, while building the package is fine, afterwards trying to import it I get an error:~~
```
>>> import sknetwork
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/fwf4hxkg3nwmdk2n49z6i9cixl7njigc-python3.12-scikit-network-0.33.0/lib/python3.12/site-packages/sknetwork/__init__.py", line 9, in <module>
    import sknetwork.topology
  File "/nix/store/fwf4hxkg3nwmdk2n49z6i9cixl7njigc-python3.12-scikit-network-0.33.0/lib/python3.12/site-packages/sknetwork/topology/__init__.py", line 2, in <module>
    from sknetwork.topology.cliques import count_cliques
ModuleNotFoundError: No module named 'sknetwork.topology.cliques'
```
Edit 27-09-2024: This was a fsck-up from my site; apparently `python3.11` inside the nixpkgs-review sets the search path wrong for the modules. Now verified the import with both 3.11 and 3.12, both work totally fine!

Thus: LGTM!
