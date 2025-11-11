From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Tracy_0.11.1_=E2=86=92_0.12.1?=
Date: Tue, 11 Nov 2025 17:53:24 +0000
Message-ID: <417177.c3518074201@nixpkgs.nixlore.dev>
In-Reply-To: <417177@nixpkgs.nixlore.dev>
References: <417177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417177#issuecomment-3518074201
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should pbobably keep some past versions (`tracy_011`, `tracy_012` etc), since Tracy protocol is neither backwards NOR forwards compatible! (binary protocol version must match *exactly*)

i.e. Tracy 0.13 cannot connect to app binary compiled with Tracy 0.12 or 0.11, and its not always possible to match the library version to the Tracy client 

(for example, one of the use-cases is Rust, Bevy 0.17 uses the Tracy 0.12 protocol out-of-the-box in development, so Tracy 0.13 won't be able to connect
tbh i've just been using Windows builds of `tracy` through wine instead of ones from the package manager for this exact reason, it just makes it incredibly easy to switch between them per project)
