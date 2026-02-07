From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Sat, 07 Feb 2026 09:22:18 +0000
Message-ID: <293452.c3864015857@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-3864015857
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rec vs finalAttrs in pkgs/by-name after my prs
```fish
$ rg -o '[a-zA-Z]+ rec \{' | cut -d: -f2- | sort | uniq -c | sort -n | tail -n10
     29 buildPlugin rec {
     56 buildMavenPackage rec {
     69 buildDotnetModule rec {
    121 buildMix rec {
    136 buildPythonPackage rec {
    170 buildGoModule rec {
    201 buildPythonApplication rec {
    215 buildNpmPackage rec {
    249 buildRustPackage rec {
   1337 mkDerivation rec {
$ rg -o '[a-zA-Z]+ \(finalAttrs: \{' | cut -d: -f2- | sort | uniq -c | sort -n | tail -n10
     10 buildGraalvmNativeImage (finalAttrs: {
     12 buildAnkiAddon (finalAttrs: {
     14 buildNimPackage (finalAttrs: {
     16 Module (finalAttrs: {
     29 buildDotnetModule (finalAttrs: {
    113 buildNpmPackage (finalAttrs: {
   1046 buildPythonApplication (finalAttrs: {
   1906 buildRustPackage (finalAttrs: {
   2168 buildGoModule (finalAttrs: {
   8898 mkDerivation (finalAttrs: {
```

i think a significant chunk of these are unfree packages that I conveniently skipped with my script
