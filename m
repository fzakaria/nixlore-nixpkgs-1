From: "ramcdona" <ramcdona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Tue, 12 Nov 2024 16:47:23 +0000
Message-ID: <353536.c2471049223@nixpkgs.nixlore.dev>
In-Reply-To: <353536@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#issuecomment-2471049223
X-GitHub-Login: ramcdona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't think that OpenVSP is packaged badly.  Unconventionally perhaps, but badly no.  The traditional Unix way would have been to do nothing about the dependencies -- leave the person compiling to track them all down, compile them all, install them all, and get them all working.

If that is what you prefer, feel free to ignore the Libraries subproject and start your build process from the VSP subproject.  If you can even find all the dependencies and figure out how to get them to build, pray that they're the right versions, because all the projects are independent, we have no idea when incompatibilities are introduced as they move forward.

I don't do my development work on Windows and I'm not a fan of the platform, but about 90% of my users are on Windows with most of the remainder on Mac.  A true cross platform build system is a must.

Autoconf is a house of cards -- while prevalent in a very Unixy way, it is amazing that it ever works at all.  


I would recommend you stick with the separate Lib and VSP build for now -- at least until you prove out that whatever options you want to use get passed through everywhere.

Are you a VSP user, or someone coming from the distribution side just wanting to help package this?  If the former, it should be pretty easy to modify OpenVSP to pass any of the build variables that are missing around.  If the latter, then I recommend you ask a VSP user (@luzpaz) to take care of this as it is a lot to ask of a distribution side packager.


The CMake build system will build a *.deb, *.rpm, or *.zip file.  If you're going to strip stuff out of it, I would suggest you just use the *.zip file, it'll make your life that much easier.


Installing to /opt is the CMake default -- I have made no decisions about it.  I'd be willing to be that passing 

-DCMAKE_INSTALL_PREFIX=/desired/install/path

Would have the desired effect.

Where do you want the files installed?  What is your preference?

OpenVSP includes:

Several executable binaries (vsp, vspscript, vspaero, vspviewer, vsploads - the rest probably don't matter).  These files should be co-located so OpenVSP can find the others.

Online help files (*.html, *.css, *.png) in the help and help/images directories.  If these get moved to someplace else, VSP will need to be modified to find them.  This is OK, but it needs to be a predictable location.

A Python package that includes lots of *.py files, but also three executables (vspaero, vspviewer, vsploads) and two binary shared libraries (vsp.so and vsp_g.so).

A collection of example user-defined components in the 'CustomScripts' directory.  OpenVSP will search for this directory in 1) the user's home directory 2)the location where the vsp executable is stored 3) the working directory when VSP was launched.

A bunch of other example files of decreasing importance.

How would you like to see this installed on a Linux distribution?
