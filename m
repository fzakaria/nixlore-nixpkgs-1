From: "Shihira" <Shihira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prefect init module
Date: Fri, 14 Mar 2025 05:59:57 +0000
Message-ID: <386895.c2723692035@nixpkgs.nixlore.dev>
In-Reply-To: <386895@nixpkgs.nixlore.dev>
References: <386895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386895#issuecomment-2723692035
X-GitHub-Login: Shihira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada  Thank you for your package and module, they are very helpful. I succeeded to get the worker service to work as well, and the crash I observed was mainly because the worker spawned another python process that didn't inherit any python package from the main prefect process. My approach was to wrap the prefect environment with a devShell, but maybe the better way could be to use `makeWrapper` with some fine-tuned arguments.
