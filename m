From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow overriding duplicates in DLL dependencies at dotnet-sdk-setup-hook.sh
Date: Mon, 13 Jan 2025 15:55:23 +0000
Message-ID: <373492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373492
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a user sets runtime a identifier, as for example:
```
<RuntimeIdentifiers>linux-x64;win-x64</RuntimeIdentifiers>
```
nuget-to-json command creates a lock file containing entries with runtime packages. This is great, but fails during the nuget cache construction, since `dotnet-sdk.packages` is already in the nugetCache.

A simple solution to that problem is to override a simlink to what any of the entries as far as we get the same dll multiple times.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373492
base-commit: e85ca752493348fb50e86fed0a47e564ebf7ac36
