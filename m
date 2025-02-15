From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lmstudio: 0.3.6 -> 0.3.7
Date: Sat, 15 Feb 2025 05:22:12 +0000
Message-ID: <375373.c2660749018@nixpkgs.nixlore.dev>
In-Reply-To: <375373@nixpkgs.nixlore.dev>
References: <375373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375373#issuecomment-2660749018
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin will eventually get fixed upstream via the fix promised for this issue: https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/347

> I also tried installing it on `aarch64-darwin`, but when trying to open it, it gives this warning: https://private-user-images.githubusercontent.com/8657866/409384335-90ba5964-38a0-4120-9146-f0f9de3d2362.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Mzk1OTY1MzIsIm5iZiI6MTczOTU5NjIzMiwicGF0aCI6Ii84NjU3ODY2LzQwOTM4NDMzNS05MGJhNTk2NC0zOGEwLTQxMjAtOTE0Ni1mMGY5ZGUzZDIzNjIucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI1MDIxNSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNTAyMTVUMDUxMDMyWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9ZDM0MTVkNGU0ZTVkZGFhYTc0NjBjZDM4ZDliMjFlNmY3ZjQyYjFjMTM2OTNjYWVhOTAwZDg4NzNiNGY0NmM5ZCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.j8YZZ2aMtqUw6eHLp3-1bKMbU2hkMPDWtzm3BANsWo8
>

For these type of app error's I've see `xattr -cr /Applications/<YOUR_APP>.app` sometimes fix this by nuking all extended attributes...  DeepSeek says this can commonly be be due to quarantine which it thinks is more safely removed using `xattr -d com.apple.quarantine /path/to/App.app`, so maybe try that first before `-cr`
