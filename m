From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 20:58:46 +0000
Message-ID: <385366.c2686181465@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686181465
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is probably related to how `cacert` is loaded.
No idea why this hasn't happen for others.

The relevant lines of the `requests` library:
```py
    _preloaded_ssl_context.load_verify_locations(
        extract_zipped_paths(DEFAULT_CA_BUNDLE_PATH)
    )
```
`DEFAULT_CA_BUNDLE_PATH = requests.certs.where()`
`requests.certs.where` is an alias to `certifi.where`

in any case, try running this (inside the repo root):
`nix-shell -p -I nixpkgs=./. 'cacert' 'python3.withPackages (ps: [ps.requests])' --run 'python3 -m requests.certs'`

It should print something similar:
```
<frozen runpy>:128: RuntimeWarning: 'requests.certs' found in sys.modules after import of package 'requests', but prior to execution of 'requests.certs'; this may result in unpredictable behaviour
/nix/store/2vjhfxc2vpval8v76v0hn1d2rpincpgd-nss-cacert-3.108/etc/ssl/certs/ca-bundle.crt
```
Could you send the output?

Also, try reading the `.crt` file, since it looks like there is some issue with the permissions.
