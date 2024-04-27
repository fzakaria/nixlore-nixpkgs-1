From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa: NixOS cannot run dynamically linked executables intended for generic linux environments out of the box
Date: Sat, 27 Apr 2024 02:12:32 +0000
Message-ID: <306167.c2080321350@nixpkgs.nixlore.dev>
In-Reply-To: <306167@nixpkgs.nixlore.dev>
References: <306167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306167#issuecomment-2080321350
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the error message suggests, running binaries dynamically linked against a global library path such as `/home/tiec/.local/share/firefoxpwa/runtime/firefox` is not supported in NixOS.

The tool should ideally be made to run a user-provided instance of firefox rather than some unmanaged binary version. That way it could simply use the firefox binary from Nixpkgs and all would be well.
