From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: 10.4 -> 10.5
Date: Tue, 08 Apr 2025 11:44:32 +0000
Message-ID: <396610.r2749679551@nixpkgs.nixlore.dev>
In-Reply-To: <396610@nixpkgs.nixlore.dev>
References: <396610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396610#pullrequestreview-2749679551
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works, although after the upgrade from 10.3 to 10.5 (I've skipped 10.4 because its `winegcc` segfaults) I had to copy everything installed in `lib/wine/x86_64-windows/` to my `~/.wine/drive_c/windows/system32/` (and `lib/wine/i386-windows/` to `~/.wine/drive_c/windows/syswow64/`) to add the missing `cryptbase.dll` ([advapi32 has added a forward to cryptbase](https://source.winehq.org/WineAPI/advapi32.html)), otherwise even running `winecfg` was reporting `0108:err:module:find_forwarded_export module not found for forward 'cryptbase.SystemFunction036' used by L"C:\\windows\\system32\\advapi32.dll"` and programs that tried to use it were crashing.

Reviewed-by: orivej <orivej@users.noreply.github.com>
