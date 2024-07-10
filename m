From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Wed, 10 Jul 2024 00:12:58 +0000
Message-ID: <262131.c2219106373@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2219106373
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda @Mic92 @tjni @winterqt @zowoq

Sorry to ping the whole rust team -- are any of you on darwin?

If so, any thoughts on the saga above getting lldb to work with a nix-built rust binary?

Would a patch adding something like `postInstall = lib.mkIf (releaseType == "debug" && stdenv.isDarwin) "${pkgs.llvmPackages.llvm}/bin/dsymutil $out/bin/${pname}";` be reasonable?

Any other ideas on why the debug symbols don't seem to work without creating a separate `.dSYM` via dsymutil? Thanks so much for any suggestions!
