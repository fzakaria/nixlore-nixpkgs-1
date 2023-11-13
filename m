From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 02:13:42 +0000
Message-ID: <265783.c1807373976@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1807373976
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One notable concern I have left here is secrets management. Environment variables and command-line arguments are both visible to the entire system through `/proc`, so they're not good methods to pass secrets to a process. Can we perhaps get it to read in the secrets from stdin or a file with restrictive permissions? If not, can we at least limit the time of exposure to the moment `login` is being called? Similarly for the ldap password.
