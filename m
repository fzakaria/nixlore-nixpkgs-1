From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Wed, 10 Jan 2024 23:56:21 +0000
Message-ID: <275947.c1885945190@nixpkgs.nixlore.dev>
In-Reply-To: <275947@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#issuecomment-1885945190
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split up and reworded the commits, updated the interface of `cxxStdlib`: now it's a record of `{ kind, package, solib}`, where the `package` can be used to access meta and `version`, and the `solib` is the path to `lib/` which already accounts for the `system.config`. This way it's hardcoded once in the cc-wrapper and we can re-use it for our autopatchelf needs

I'll now see if I can make a stdenv adapter automating this whole business
