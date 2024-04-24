From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Wed, 24 Apr 2024 21:36:15 +0000
Message-ID: <271307.c2075889726@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2075889726
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i.e. this is extremely stupid, but its performance should not be surprising to anyone:

```nix
# include all files in some/dir
fileset.directoryFilter {
  recurseInto = { ... }: true;
  includeFile = { components, ... }: components == ["some" "dir"];
} ./.

```

I am sure that no matter the API, people can invent a stupid way to use it. Please don't let that hold back knowledgeable users.
