From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: Reliably detect nix-prefetch-git
Date: Wed, 10 Jul 2024 22:32:36 +0000
Message-ID: <322769.c2221637836@nixpkgs.nixlore.dev>
In-Reply-To: <322769@nixpkgs.nixlore.dev>
References: <322769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322769#issuecomment-2221637836
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this broke updating derivations that don't have `src.fetcher`, like when using `fetchFromGitHub`:

```
  File "/nix/store/ba7v5i404wazig8vnajhccr259m514jv-update-python-libraries", line 287, in _get_latest_version_github
    if git_fetcher_args or _get_attr_value(f"{attr_path}.src.fetcher").endswith("nix-prefetch-git"):
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'endswith'
```
