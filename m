From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dir man page missing XDG user dir names
Date: Fri, 02 Aug 2024 19:37:58 +0000
Message-ID: <299081.c2266028957@nixpkgs.nixlore.dev>
In-Reply-To: <299081@nixpkgs.nixlore.dev>
References: <299081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299081#issuecomment-2266028957
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man page for `xdg-mime` is completely borked:
```
XDG-MIME(1)                                                 xdg-mime Manual                                                XDG-MIME(1)

  .SH "NAME" xdg-mime - command line tool for querying information about file type handling and adding descriptions for new file types

  .SH "SYNOPSIS"

    .HP 216u

      xdg-mime
       query
       {       | filetype FILE       | default mimetype
      }

    .HP 216u

      xdg-mime
       default
       application
       mimetype(s)

    .HP 216u

      xdg-mime
       install
       [--mode mode]
       [--novendor]
       mimetypes-file

    .HP 216u

      xdg-mime
       uninstall
       [--mode mode]
```
I compared the version in NixOS with a version on Nobara (Fedora-based distro) and for some reason the NixOS version has some kind of indentation applied which I guess makes the source file not valid (not familiar with source format).
It's also curious that the build dates are not set in the NixOS version.
```diff
--- (nix-build '<nixpkgs>' -A xdg-utils)/share/man/man1/xdg-mime.1.gz	2024-08-02 21:34:19.537426668 +0200
+++ /mnt/nobara-root/usr/share/man/man1/xdg-mime.1.gz	2024-08-02 21:34:19.540081461 +0200
@@ -1,13 +1,13 @@
 '\" t
 .\"     Title: xdg-mime
 .\"    Author: Kevin Krammer
-.\" Generator: DocBook XSL Stylesheets v1.79.2 <http://docbook.sf.net/>
-.\"      Date: 01/01/1980
+.\" Generator: DocBook XSL Stylesheets vsnapshot <http://docbook.sf.net/>
+.\"      Date: 02/11/2024
 .\"    Manual: xdg-mime Manual
 .\"    Source: xdg-utils 1.0
 .\"  Language: English
 .\"
-.TH "XDG\-MIME" "1" "01/01/1980" "xdg-utils 1.0" "xdg-mime Manual"
+.TH "XDG\-MIME" "1" "02/11/2024" "xdg-utils 1.0" "xdg-mime Manual"
 .\" -----------------------------------------------------------------
 .\" * Define some portability stuff
 .\" -----------------------------------------------------------------
@@ -27,95 +27,35 @@
 .\" -----------------------------------------------------------------
 .\" * MAIN CONTENT STARTS HERE *
 .\" -----------------------------------------------------------------
-
-  
-
-  
-
-  .SH "NAME"
+.SH "NAME"
 xdg-mime \- command line tool for querying information about file type handling and adding descriptions for new file types
-
-
-  .SH "SYNOPSIS"
-
-    .HP \w'\fBxdg\-mime\fR\ 'u
-
-      \fBxdg\-mime\fR
-       query
-       {
-	 | filetype\ \fIFILE\fR
-	 | default\ \fImimetype\fR
-      }
-    
-
-    .HP \w'\fBxdg\-mime\fR\ 'u
-
-      \fBxdg\-mime\fR
-       default
-       \fIapplication\fR
-       \fImimetype(s)\fR
-    
-
-    .HP \w'\fBxdg\-mime\fR\ 'u
-
-      \fBxdg\-mime\fR
-       install	
-       [\fB\-\-mode\ \fR\fB\fImode\fR\fR]
-       [\fB\-\-novendor\fR]
-       \fImimetypes\-file\fR
-    
-
-    .HP \w'\fBxdg\-mime\fR\ 'u
-
-      \fBxdg\-mime\fR
-       uninstall	
-       [\fB\-\-mode\ \fR\fB\fImode\fR\fR]
-       \fImimetypes\-file\fR
-    
-
-    .HP \w'\fBxdg\-mime\fR\ 'u
-
-      \fBxdg\-mime\fR
-       {
-         | \fB\-\-help\fR
-         | \fB\-\-manual\fR
-         | \fB\-\-version\fR
-      }
-    
-
-  
-
-  .SH "DESCRIPTION"
-
-    
-    .PP
+.SH "SYNOPSIS"
+.HP \w'\fBxdg\-mime\fR\ 'u
+\fBxdg\-mime\fR query {filetype\ \fIFILE\fR | default\ \fImimetype\fR}
+.HP \w'\fBxdg\-mime\fR\ 'u
+\fBxdg\-mime\fR default \fIapplication\fR \fImimetype(s)\fR
+.HP \w'\fBxdg\-mime\fR\ 'u
+\fBxdg\-mime\fR install [\fB\-\-mode\ \fR\fB\fImode\fR\fR] [\fB\-\-novendor\fR] \fImimetypes\-file\fR
+.HP \w'\fBxdg\-mime\fR\ 'u
+\fBxdg\-mime\fR uninstall [\fB\-\-mode\ \fR\fB\fImode\fR\fR] \fImimetypes\-file\fR
+.HP \w'\fBxdg\-mime\fR\ 'u
+\fBxdg\-mime\fR {\fB\-\-help\fR | \fB\-\-manual\fR | \fB\-\-version\fR}
+.SH "DESCRIPTION"
+.PP
 The xdg\-mime program can be used to query information about file types and to add descriptions for new file types\&.
-
-  
-  .SH "COMMANDS"
-
-    
-    
-
-      .PP
+.SH "COMMANDS"
+.PP
 query file
 .RS 4
-
-	
-	
-	  Returns the file type of
+Returns the file type of
 \fIFILE\fR
 in the form of a MIME type\&.
 .sp
-
-	  Please note that
+Please note that
 \fIFILE\fR
 names starting with a
 \-
 will be rejected, this can be mitigated:
-
-      
-        
 .sp
 .RS 4
 .ie n \{\
@@ -129,7 +69,6 @@
 \fBrealpath\fR
 as a preprocessor\&.
 .RE
-		
 .sp
 .RS 4
 .ie n \{\
@@ -144,81 +83,55 @@
 sed \-E \*(Aqs|^[^/]|\&./\e0|\*(Aq
 as a preprocessor\&.
 .RE
-      .sp
-
-	  The
+.sp
+The
 \fIquery file\fR
 option is for use inside a desktop session only\&. It is not recommended to use xdg\-mime query file as root\&.
-
-	
-      .RE
-
-      .PP
+.RE
+.PP
 query default
 .RS 4
<snip>
```
