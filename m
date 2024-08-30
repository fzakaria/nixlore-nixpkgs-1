From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Default storage configuration is prone to sqlite database leaks
Date: Fri, 30 Aug 2024 07:29:50 +0000
Message-ID: <338339.c2320337634@nixpkgs.nixlore.dev>
In-Reply-To: <338339@nixpkgs.nixlore.dev>
References: <338339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338339#issuecomment-2320337634
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A symptom of the same bug is that the `tandoor-recipes-manage` file can also be read. Now it shouldn't contain any secrets, as those would also be in the Nix store, but it might reveal some information about the deployment to an outsider.

I have found at least one public instance of tandoor where I could read the contents of tandoor-recipes-manage.

Most deployments use Postgres, so I couldn't find a public instance with the main issue
