From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Sun, 08 Dec 2024 22:23:52 +0000
Message-ID: <363152.c2526410864@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2526410864
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{
  Cocoa,
  CoreGraphics,
  ForceFeedback,
  OpenAL,
  OpenGL,
  SDL,
  addDriverRunpath,
  alembic,
  blender,
... }:
```
 
I looked at the derivation. Why is blender an input for building blender?
 
 I tried modifying my home-manager into:
 
 ```
 ((blender.override { cudaSupport = true; }).withPackages (pyPkgs:
  with pyPkgs; [
    diffusers
  ]))
 ```
 but it did not install blender at all.
