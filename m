From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/test-driver: Add Junit XML report creation
Date: Fri, 12 Apr 2024 12:58:34 +0000
Message-ID: <301772.c2051714830@nixpkgs.nixlore.dev>
In-Reply-To: <301772@nixpkgs.nixlore.dev>
References: <301772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301772#issuecomment-2051714830
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great improvement. I'd love to see one last change: 

`AbstractLogger` that is subclassed by `TerminalLogger`, `XMLLogger`, and `JUnitXMLLogger`, does not have to have the same interface as `CompositeLogger`. If `AbstractLogger` implementations keep implementing the *bare minimum* of functionality (e.g. only `nested` but not `subtest`), we can enrich the CompositeLogger with all the extra non-atomic functionality to build on top of the abstract core functionality and end up with less duplicate logic.

Can you please do that?
