From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Sat, 02 Nov 2024 13:46:11 +0000
Message-ID: <353121.c2452995443@nixpkgs.nixlore.dev>
In-Reply-To: <353121@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#issuecomment-2452995443
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested build for `x86_64-linux`:

```
[david@nixos]$ nix-build -A sccmhunter
/nix/store/yw4z8kqmjr3i0iynamdcrph1n10m0fnp-sccmhunter-1.0.6-unstable-2024-10-30
```

And package runs as expected:

```
[david@nixos]$ ./result/bin/sccmhunter.py --help
SCCMHunter v1.0.5 by @unsigned_sh0rt
                                                                                                         
 Usage: sccmhunter [OPTIONS] COMMAND [ARGS]...                                                           
                                                                                                         
╭─ Options ─────────────────────────────────────────────────────────────────────────────────────────────╮
│ --help  -h        Show this message and exit.                                                         │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─ Commands ────────────────────────────────────────────────────────────────────────────────────────────╮
│ admin   Run administrative commands through the AdminService API.                                     │
│ dpapi   Extract SCCM secrets from DPAPI encrypted blobs, requires Local Administrator privileges.     │
│ find    Enumerate LDAP for SCCM assets.                                                               │
│ http    Abuse client enrollment.                                                                      │
│ mssql   MSSQL relay abuse.                                                                            │
│ show    Show and/or recon table results.                                                              │
│ smb     Profile and Enumerate SMB shares of discovered SCCM servers.                                  │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────╯
```
