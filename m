From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Tue, 16 Jul 2024 07:25:39 +0000
Message-ID: <327572.c2230206099@nixpkgs.nixlore.dev>
In-Reply-To: <327572@nixpkgs.nixlore.dev>
References: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572#issuecomment-2230206099
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered a similar problem when thinking of writing a certain automatic update related script - where I want to be able to know in advance whether an update should go through the `staging` branch, without running an ofborg evaluation locally (which is too resource demanding). The approaches I was thinking of are:

- Count how many direct reverse dependencies exist for the package.
- Lookup for previous PRs of the package and see if they targeted `staging`.
- Parse the commit log from the last update commit up to the current `HEAD`, and see if there was a `staging-next` related merge.

Related effort:

https://github.com/NixOS/GSoC/blob/main/ideas/2024.md#outpath-cache-for-faster-automation
