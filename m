From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: fix hash
Date: Sat, 20 Apr 2024 19:43:18 +0000
Message-ID: <305578.c2067765358@nixpkgs.nixlore.dev>
In-Reply-To: <305578@nixpkgs.nixlore.dev>
References: <305578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305578#issuecomment-2067765358
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. they only fixed the version fields, i guess for people who would be using this as a library.

from my own tags: `git diff v0.24.1..e56a18ee241edf9c8a4ee17508cfc727617ffbb9`

```diff
diff --git Cargo.lock Cargo.lock
index cb204564..ea563044 100644
--- Cargo.lock
+++ Cargo.lock
@@ -231,7 +231,7 @@ dependencies = [
 
 [[package]]
 name = "async-std-resolver"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "async-std",
  "async-trait",
@@ -781,7 +781,7 @@ checksum = "d231dfb89cfffdbc30e7fc41579ed6066ad03abda9e567ccafae602b97ec5024"
 
 [[package]]
 name = "hickory-client"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "cfg-if",
  "data-encoding",
@@ -803,7 +803,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-compatibility"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "data-encoding",
  "futures",
@@ -815,7 +815,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-dns"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "clap",
  "futures-util",
@@ -835,7 +835,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-integration"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "async-trait",
  "futures",
@@ -857,7 +857,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-proto"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "async-trait",
  "backtrace",
@@ -902,7 +902,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-recursor"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "async-recursion",
  "async-trait",
@@ -923,7 +923,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-resolver"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "cfg-if",
  "futures-executor",
@@ -951,7 +951,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-server"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "async-trait",
  "basic-toml",
@@ -983,7 +983,7 @@ dependencies = [
 
 [[package]]
 name = "hickory-util"
-version = "0.24.0"
+version = "0.24.1"
 dependencies = [
  "clap",
  "console",
diff --git Cargo.toml Cargo.toml
index e7705c4f..ae700db1 100644
--- Cargo.toml
+++ Cargo.toml
@@ -15,7 +15,7 @@ members = [
 exclude = ["fuzz"]
 
 [workspace.package]
-version = "0.24.0"
+version = "0.24.1"
 authors = ["The contributors to Hickory DNS"]
 edition = "2021"
 rust-version = "1.67.0"
```
