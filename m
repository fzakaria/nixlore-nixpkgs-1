From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-functions-core-tools` templates are missing from `24.05` package
Date: Mon, 21 Oct 2024 09:42:02 +0000
Message-ID: <317497.c2426155821@nixpkgs.nixlore.dev>
In-Reply-To: <317497@nixpkgs.nixlore.dev>
References: <317497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317497#issuecomment-2426155821
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@beforan Thanks for bringing this to our attention.
Looking at the packaging difference between 23.11 and 24.05, it's clear why this happens.

In 23.11, we fetch the zip (which includes the templates, as you have already found out) and patch the executables to work for NixOS.
In 24.05, we have opted for a different approach which is to compile the executables using the builder modules in nixpkgs, so there is no need for patching.

It seems that in switching packaging approaches, we have missed that some files (such as the templates directory) should also be present in the derivation.
@momeemt, since you have already created a PR for the updated version of the `azure-functions-core-tools`, would you be open to fixing this in your PR by adding the templates folder in the `postInstall` phase?
