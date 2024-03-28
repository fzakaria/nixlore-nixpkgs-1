From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.dlib segfault
Date: Thu, 28 Mar 2024 07:04:35 +0000
Message-ID: <277004.c2024538484@nixpkgs.nixlore.dev>
In-Reply-To: <277004@nixpkgs.nixlore.dev>
References: <277004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277004#issuecomment-2024538484
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate the freezing bug, I think: Importing `cv2` breaks `face_encodings`.
```console
$ nix-shell -I nixpkgs=channel:nixos-unstable -p python3Packages.{face-recognition,opencv4} --run python

Python 3.11.8 (main, Feb  6 2024, 21:21:21) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import face_recognition
>>> face_image = face_recognition.load_image_file("/path/to/face.jpg")
>>> face_recognition.face_encodings(face_image)
[array([ ... ])]
>>> import cv2
>>> face_recognition.face_encodings(face_image)

<hang>
```
