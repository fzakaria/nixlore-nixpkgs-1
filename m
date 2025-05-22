From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Thu, 22 May 2025 11:45:30 +0000
Message-ID: <383225.c2900920447@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-2900920447
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be running into this issue. I had technitium running on an LXC (NS2) and an RPI (NS1). Both functioned without issue. I needed to rebuild NS1 due to the SD card running low on space so I rebuilt on a larger SD. Previously both had run fine, handled updates fine.

But after creating the new NS1 on the RPI the state dir seems to be inaccessible by technitiium on a fresh install.

Note: all my builds are on nixos unstable. Latest build for my NS1 attempted on https://github.com/NixOS/nixpkgs/commit/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f (Latest nixos-unstable at time of testing)

```
May 22 12:40:39 ns1 technitium-dns-server[4994]: System.UnauthorizedAccessException: Access to the path '/var/lib/technitium-dns-server/blocklists' is denied.
May 22 12:40:39 ns1 technitium-dns-server[4994]:  ---> System.IO.IOException: Permission denied
May 22 12:40:39 ns1 technitium-dns-server[4994]:    --- End of inner exception stack trace ---
May 22 12:40:39 ns1 technitium-dns-server[4994]:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
May 22 12:40:39 ns1 technitium-dns-server[4994]:    at System.IO.Directory.CreateDirectory(String path)
May 22 12:40:39 ns1 technitium-dns-server[4994]:    at DnsServerCore.DnsWebService..ctor(String configFolder, Uri updateCheckUri, Uri appStoreUri) in /build/technitium-dns-server-13.6.0/DnsServerCore/DnsWebService.cs:line 141
May 22 12:40:39 ns1 technitium-dns-server[4994]:    at DnsServerApp.Program.Main(String[] args) in /build/technitium-dns-server-13.6.0/DnsServerApp/Program.cs:line 62
May 22 12:40:39 ns1 technitium-dns-server[4994]:
May 22 12:40:39 ns1 technitium-dns-server[4994]: Technitium DNS Server is stopping...
May 22 12:40:39 ns1 technitium-dns-server[4994]: Technitium DNS Server was stopped successfully.
May 22 12:40:39 ns1 systemd[1]: technitium-dns-server.service: Deactivated successfully.
```
