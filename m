From: "hertrste" <hertrste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/test-driver: Add Junit XML report creation
Date: Mon, 15 Apr 2024 11:26:33 +0000
Message-ID: <301772.c2056597970@nixpkgs.nixlore.dev>
In-Reply-To: <301772@nixpkgs.nixlore.dev>
References: <301772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301772#issuecomment-2056597970
X-GitHub-Login: hertrste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AbstractLogger that is subclassed by TerminalLogger, XMLLogger, and JUnitXMLLogger, does not have to have the same interface as CompositeLogger. If AbstractLogger implementations keep implementing the bare minimum of functionality (e.g. only nested but not subtest), we can enrich the CompositeLogger with all the extra non-atomic functionality to build on top of the abstract core functionality and end up with less duplicate logic.

I simplified the `AbstractLogger` interface a bit by removing the `print_serial_logs(self, enable: bool)` function which is now only available in the `CompositeLogger`.

Unfortunately, I think removing the `subtest` call from the AbstractLogger is not possible, because the new `JunitXMLLogger` needs to differentiate between `subtest` and `nested` calls.
It would be possible to extend the `nested`  function to receive the type of nesting e.g. `nested(message, NestedType.SUBTEST)`, `nested(message, NestedType.GENERIC)` but I am not sure if this increases readability or improves the API instead of having the 2 function calls separately.
