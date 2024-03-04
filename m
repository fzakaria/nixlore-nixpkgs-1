From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: Add opencv 4.7.0 compatibility soname's
Date: Mon, 04 Mar 2024 07:15:22 +0000
Message-ID: <293126.c1975874120@nixpkgs.nixlore.dev>
In-Reply-To: <293126@nixpkgs.nixlore.dev>
References: <293126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293126#issuecomment-1975874120
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is equivalent to my attempt to use patchelf to rewrite the OpenCV 4.7 *.so dependencies with the 4.9 ones. While it's true that it builds, Citrix Workspace doesn't work for me. I get the following error:

```
(wfica:111307): Gdk-ERROR **: 08:10:26.484: The program 'wfica' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadAccess (attempt to access private resource denied)'.
  (Details: serial 564 error_code 10 request_code 130 (MIT-SHM) minor_code 1)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

I'm on Wayland, I tried with `GDK_BACKEND=wayland` and without. Could someone else confirm that it works on their machine? If it's just me then I don't mind approving the MR since I can easily mix different nixpkg sources to make it work on my machine.
