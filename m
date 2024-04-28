From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exam-monitor: init at 24044
Date: Sun, 28 Apr 2024 20:47:28 +0000
Message-ID: <291708.rc1582377789@nixpkgs.nixlore.dev>
In-Reply-To: <291708.patch.8dc1cadca9a0@nixpkgs.nixlore.dev>
References: <291708@nixpkgs.nixlore.dev> <291708.patch.8dc1cadca9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291708#discussion_r1582377789
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exam-monitor/package.nix b/pkgs/by-name/ex/exam-monitor/package.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "exam-monitor";
> +  version = "24044";
> +
> +  src = fetchurl {
> +    url = "https://login.exammonitor.dk/exam.jar";

This url does not enforce the version, meaning the hash will break in the future. Please replace it with a archive.org url
