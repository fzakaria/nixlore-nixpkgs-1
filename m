From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Tue, 25 Mar 2025 15:48:18 +0000
Message-ID: <343254.c2751724453@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2751724453
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to dynamically load the "cuda" shared library 

I only found code loading `lib_name = "cudart"` in there, so I presume the driver is loaded by cudart. Could you please verify which libcudart is being loaded (`LD_DEBUG=libs`) and that that library has indeed `driverRunpath` in its `DT_RUNPATH`?

> Error: DriverError(CUDA_ERROR_UNKNOWN, "unknown error")

Hm, can we do LD_DEBUG=libs and (separately) strace?
