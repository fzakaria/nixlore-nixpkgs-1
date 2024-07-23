From: "saippua" <saippua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflow and grpcio
Date: Tue, 23 Jul 2024 12:10:04 +0000
Message-ID: <329378.c2245073723@nixpkgs.nixlore.dev>
In-Reply-To: <329378@nixpkgs.nixlore.dev>
References: <329378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329378#issuecomment-2245073723
X-GitHub-Login: saippua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so `grpcio` is overridden because `grpc` and `protobuf` need to be overridden. `grpc` is overridden because of some conflict with `nvcc` and `protobuf` is overridden for some reason concerning `abseil`.

Is there a standard procedure for cases like this?  I guess applying the tensorflow overrides to `grpcio`, `grpc` and `protobuf` globally within my nixpkgs would solve the collision, assuming that the overrides don't spawn other errors with other packages, but that doesn't seem like a very stable solution. Is there some way to let the colliding packages coexist within the environment?
