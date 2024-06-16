From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Sun, 16 Jun 2024 14:01:57 +0000
Message-ID: <318036.c2171676713@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2171676713
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunealy bumping JetBrains JDK to 21 breaks source-building IDEA Community: https://github.com/NixOS/nixpkgs/pull/316185#issuecomment-2169346817

IDEA sources seems requires building with JDK 17 as:

1. IDEA source has modules with language level of Java 1.7 which seems to be not supported by JDK 21;
2. Bumping such modules to Java 1.8 did't work properly and may requires non trivial changes IMO.
