From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: customComponents must use buildHomeAssistantComponent
Date: Fri, 26 Jul 2024 13:47:24 +0000
Message-ID: <330152.c2252805573@nixpkgs.nixlore.dev>
In-Reply-To: <330152@nixpkgs.nixlore.dev>
References: <330152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330152#issuecomment-2252805573
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally used a Python package defined in a `let` statement with the same attribute name as a custom component. The cryptic error message I got was that `dirname` is missing an argument.
The only way to do this at eval time I see is giving each custom component a certain passthru attribute and checking that everything in the list has it.
