From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Fri, 22 Mar 2024 17:07:22 +0000
Message-ID: <297556.c2015531901@nixpkgs.nixlore.dev>
In-Reply-To: <297556@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#issuecomment-2015531901
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, let's say we force it to use jdk19 but we're working on a project with jdk17, we will almost certainly have the java command in out $PATH, however because it's patched to use jdk19 it uses the newer java, which differs from the user's environment. I know it's not nix-y, but I think it's more correct.

I think generally speaking you can start jdtls with a version of Java >= the project code. I don't think it is a problem to run e.g. jdk19 for a jdk17 project. But that is just from memory and I'm not certain of that.

And I think you are right, it would be better to use the same version of Java (and Gradle) that the user is running in their project. But in that case, I think a better solution is a project-specific Nix shell:
```java
{ pkgs ? import <nixpkgs> {} }:
 
pkgs.mkShell {
    buildInputs = with pkgs; [ 
      jdk17
      (jdt-language-server.override { java = jdk17; })
    ];
}
```
