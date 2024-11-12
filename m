From: "ramcdona" <ramcdona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Tue, 12 Nov 2024 06:25:28 +0000
Message-ID: <353536.c2469703960@nixpkgs.nixlore.dev>
In-Reply-To: <353536@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#issuecomment-2469703960
X-GitHub-Login: ramcdona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a one-stop build for OpenVSP, that exists.

Just point CMake at the [SuperProject](https://github.com/OpenVSP/OpenVSP/tree/main/SuperProject).  It will build the required libraries and then build the main VSP project -- all as one step.

You can tell the SuperProject to use any of the system installed libraries that your Linux Distribution bundles.  Anything not provided by the distribution will be built statically and linked in.

I'll admit that the SuperProject doesn't get a lot of use, so if something there is out of date, let me know -- it is a bug.  Ideally, any of the OpenVSP CMake-type build options should be able to be passed to the SuperProject and down to the Libraries and VSP sub-projects.

While not super common, this is not a pattern that I cam up with -- it is usually called the 'SuperBuild' pattern in the CMake world.

Every one of the bundled libraries can be bypassed for a system-installed version with a command line parameter passed to CMake.  For example...

-DVSP_USE_SYSTEM_FLTK=True

If you want to bypass 100% of the libraries, then you can just go directly to the VSP project.  However, that is impractical because we have a bunch of esoteric dependencies that you aren't going to have on the system.

I bundle the dependencies as *.zip files for two reasons...

1) Most importantly, I have users who need to build OpenVSP on air-gapped machines where they do not have the ability to ask a sys-admin to install a bunch of packages.  A build system that connects over the internet to obtain dependencies won't work.

2) Using the zip files (with the upstream project git SHA in the name) allows me to rigorously identify exactly the version of the library that was used to build a particular release.  Likewise, anyone building that version knows they are using the exact same version of the dependency as I am.

OpenVSP ends up using modified or between-release versions of many of its dependencies.  Usually these are just build fixes, but often enough they are more than that.  In general, these upstream projects move very slowly about accepting changes and making 'official' releases including what is needed.

A bunch of OpenVSP's dependencies are pretty esoteric.  There is no reasonable expectation that they will become packages in most Linux distributions.  Most projects would strip apart their build system and just dump the files into their source tree.  Using the ExternalProject_Add pattern allows us to mostly keep these projects at an arms length and use the upstream build system.  It also makes it much easier to update to new versions when the upstream project updates.

I 100% do not expect my users to deal with any of this.  I expect my users to download VSP from the website and run it there.  My users are aircraft designers.  Most of them have never used a compiled language in their lives -- if they have, it was Fortran 30 years ago in college.

One challenge with Linux builds (why OpenVSP's install target is unsatisfying) is that the Linux paradigm doesn't really it OpenVSP very well.  I would love some help here.  OpenVSP is not only distributed with a handful of executables, but also a whole bunch of example files and other similar stuff.  Where is the Unixy place to put stuff like that?  It needs to be easy to navigate to (easy to find) by the user.

Many of my Linux users don't want OpenVSP installed on their system -- they prefer working with a local version in their home directory.  This gives them the ability to update frequently without involving the sys-admin.  It also makes it easy for them to keep multiple versions around in an unsophisticated way.

I'm more than happy to take feedback, but you have to realize that I'm pretty much a one-man show.  I work nearly full time on OpenVSP as a freelancer -- but that also means that development priorities are set by the paying customers.

I have zero time to learn the packaging requirements of a bunch of random Linux distributions.  Help and patches are of course accepted.
