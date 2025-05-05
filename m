From: "John Locke" <john@freelock.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] feat(perlPackages): add CPAN packages required by LedgerSMB
Date: Mon, 05 May 2025 17:22:30 +0000
Message-ID: <404421.patch.88d3e900ed2f@nixpkgs.nixlore.dev>
In-Reply-To: <404421@nixpkgs.nixlore.dev>
References: <404421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404421/commits/88d3e900ed2f8960c98e30cb1e8566215ebd0dda
X-GitHub-Login: freelock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 547 ++++++++++++++++++++++++++++++-
 1 file changed, 538 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4590a9b3fd36..5c8e9ac1111b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1641,6 +1641,18 @@ with self;
     };
   };
 
+  ArrayPrintCols = buildPerlPackage {
+    pname = "Array-PrintCols";
+    version = "2.6";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AK/AKSTE/Array-PrintCols-2.6.tar.gz";
+      hash = "sha256-y2gzCcX8p1UaK+HDkY5GgnZX+Xwb/bhpgiKzJfEdVeE=";
+    };
+    propagatedBuildInputs = [ FileShareDir ];
+    meta = {
+    };
+  };
+
   ArrayRefElem = buildPerlPackage {
     pname = "Array-RefElem";
     version = "1.00";
@@ -2340,6 +2352,54 @@ with self;
     };
   };
 
+  BeamEmitter = buildPerlPackage {
+    pname = "Beam-Emitter";
+    version = "1.007";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Beam-Emitter-1.007.tar.gz";
+      hash = "sha256-cBmNscasPWIX2Nl8ZXfRZpVBijuM+q6FOIojUJ9GnZU=";
+    };
+    buildInputs = [ TestAPI TestFatal TestLib ];
+    propagatedBuildInputs = [ ModuleRuntime Moo TypeTiny ];
+    meta = {
+      homepage = "https://github.com/preaction/Beam-Emitter";
+      description = "Role for event emitting classes";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  BeamService = buildPerlPackage {
+    pname = "Beam-Service";
+    version = "0.001";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Beam-Service-0.001.tar.gz";
+      hash = "sha256-YSj9I8RZC/jYBYoBV6VgoiU3fDx7iZJYsD/BcZBZUdQ=";
+    };
+    buildInputs = [ TestFatal ];
+    propagatedBuildInputs = [ Moo TypeTiny ];
+    meta = {
+      homepage = "https://github.com/preaction/Beam-Service";
+      description = "Role for services to access Beam::Wire features";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  BeamWire = buildPerlPackage {
+    pname = "Beam-Wire";
+    version = "1.026";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Beam-Wire-1.026.tar.gz";
+      hash = "sha256-L+6L9WXeEQpGu0ZQAn6cdLjTaQqWlCdxEaJdwAI632c=";
+    };
+    buildInputs = [ TestDeep TestDifferences TestException TestLib ];
+    propagatedBuildInputs = [ BeamEmitter BeamService ConfigAny DataDPath ModuleRuntime Moo PathTiny Throwable TypeTiny YAML ];
+    meta = {
+      homepage = "https://github.com/preaction/Beam-Wire";
+      description = "Lightweight Dependency Injection Container";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   BeanstalkClient = buildPerlPackage {
     pname = "Beanstalk-Client";
     version = "1.07";
@@ -8018,6 +8078,22 @@ with self;
     };
   };
 
+  DataDPath = buildPerlPackage {
+    pname = "Data-DPath";
+    version = "0.60";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SC/SCHWIGON/Data-DPath-0.60.tar.gz";
+      hash = "sha256-mfRCbUWMW7jUxRDgwmKcioiuT0ZhwLHkXFVQNi+S7ME=";
+    };
+    buildInputs = [ TestDeep ];
+    propagatedBuildInputs = [ ClassXSAccessor IteratorUtil SubExporter aliased ];
+    meta = {
+      homepage = "http://metacpan.org/release/Data-DPath";
+      description = "DPath is not XPath!";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   DataDump = buildPerlPackage {
     pname = "Data-Dump";
     version = "1.25";
@@ -8993,6 +9069,21 @@ with self;
     };
   };
 
+  DateTimeFormatDurationISO8601 = buildPerlPackage {
+    pname = "DateTime-Format-Duration-ISO8601";
+    version = "0.008";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/DateTime-Format-Duration-ISO8601-0.008.tar.gz";
+      hash = "sha256-LAFPeyuZCriWt236zy3Vhi1fN1nj4NJN0Y31a3eEbIs=";
+    };
+    propagatedBuildInputs = [ DateTime ];
+    meta = {
+      homepage = "https://metacpan.org/release/DateTime-Format-Duration-ISO8601";
+      description = "Parse and format ISO8601 duration";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   DateTimeFormatFlexible = buildPerlPackage {
     pname = "DateTime-Format-Flexible";
     version = "0.34";
@@ -13723,6 +13814,34 @@ with self;
     };
   };
 
+  FilePathList = buildPerlPackage {
+    pname = "File-PathList";
+    version = "1.04";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AD/ADAMK/File-PathList-1.04.tar.gz";
+      hash = "sha256-4+J5nzvO6uSZL+MeqJLDTpFB+SN1mM+tvImCTt56Ziw=";
+    };
+    propagatedBuildInputs = [ ParamsUtil ];
+    meta = {
+      description = "Find a file within a set of paths (like @INC or Java classpaths)";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  FilePathTiny = buildPerlPackage {
+    pname = "File-Path-Tiny";
+    version = "1.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/File-Path-Tiny-1.0.tar.gz";
+      hash = "sha256-LsF42juYmeS0ZquLce27K/I6Awfr4C/seqH1gm9h9Vo=";
+    };
+    propagatedBuildInputs = [ TestException ];
+    meta = {
+      description = "Recursive versions of mkdir() and rmdir() without as much overhead as File::Path";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   FilePid = buildPerlPackage {
     pname = "File-Pid";
     version = "1.01";
@@ -17803,6 +17922,30 @@ with self;
     };
   };
 
+  Iterator = buildPerlPackage {
+    pname = "Iterator";
+    version = "0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RO/ROODE/Iterator-0.03.tar.gz";
+      hash = "sha256-W4igQ06wSSe9CmXm+SDzrmrDmzIucuGxlwGLcLDO+H8=";
+    };
+    propagatedBuildInputs = [ ExceptionClass ];
+    meta = {
+    };
+  };
+
+  IteratorUtil = buildPerlPackage {
+    pname = "Iterator-Util";
+    version = "0.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RO/ROODE/Iterator-Util-0.02.tar.gz";
+      hash = "sha256-YYLkiPHxlh2GU9a7PssSIndv8oNbUawSCRjFI4wetWM=";
+    };
+    propagatedBuildInputs = [ ExceptionClass Iterator ];
+    meta = {
+    };
+  };
+
   GeographyCountries = buildPerlPackage {
     pname = "Geography-Countries";
     version = "2009041301";
@@ -18207,6 +18350,20 @@ with self;
     };
   };
 
+  JSONSchemaValidator = buildPerlPackage {
+    pname = "JSONSchema-Validator";
+    version = "0.011";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PU/PUTINTSEV/JSONSchema-Validator-0.011.tar.gz";
+      hash = "sha256-7ZH3OWhWZ4lF/CQloufF4340U+AQW2SKVJXzbPOepAw=";
+    };
+    propagatedBuildInputs = [ URI ];
+    meta = {
+      description = "Validator for JSON Schema Draft4/Draft6/Draft7 and OpenAPI Specification 3.0";
+      license = lib.licenses.mit;
+    };
+  };
+
   JSONValidator = buildPerlPackage {
     pname = "JSON-Validator";
     version = "5.14";
@@ -19117,6 +19274,22 @@ with self;
     };
   };
 
+  LocaleCLDR = buildPerlModule {
+    pname = "Locale-CLDR";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-v0.46.0.tar.gz";
+      hash = "sha256-UMQgOSWX4L9LARxdPsQ/Ft9BT0vT+SleaAERh0xPMZI=";
+    };
+    buildInputs = [ TestException ];
+    propagatedBuildInputs = [ ClassLoad DateTime DateTimeLocale Moo MooXClassAttribute TypeTiny UnicodeRegexSet namespaceautoclean ];
+    meta = {
+      homepage = "https://github.com/ThePilgrim/perlcldr";
+      description = "A Module to create locale objects with localisation data from the CLDR";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   LocaleCodes = buildPerlPackage {
     pname = "Locale-Codes";
     version = "3.76";
@@ -19258,6 +19431,19 @@ with self;
     };
   };
 
+  Locales = buildPerlPackage {
+    pname = "Locales";
+    version = "0.34";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/Locales-0.34.tar.gz";
+      hash = "sha256-6k3c6fTc/5PSBeF7xYSCQJDXqlpbrtVjMFwm6IngkM0=";
+    };
+    propagatedBuildInputs = [ FileSlurp ModuleWant StringUnicodeUTF8 TestCarp ];
+    meta = {
+      description = "Methods for getting localized CLDR language/territory names (and a subset of other data)";
+    };
+  };
+
   LocaleTextDomainOO = buildPerlPackage {
     pname = "Locale-TextDomain-OO";
     version = "1.036";
@@ -20888,6 +21074,24 @@ with self;
     };
   };
 
+  MathRandomISAACXS = buildPerlModule {
+    pname = "Math-Random-ISAAC-XS";
+    version = "1.004";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JA/JAWNSY/Math-Random-ISAAC-XS-1.004.tar.gz";
+      hash = "sha256-mveQ65LRxjMNM8baqN7PipxdzIe4F3nWsS4UuTHDuHs=";
+    };
+    buildInputs = [ TestNoWarnings ];
+    meta = {
+      homepage = "http://search.cpan.org/dist/Math-Random-ISAAC-XS";
+      description = "C implementation of the ISAAC PRNG algorithm";
+      # nix-generate-from-cpan detected lib.licenses.unfreeDistribute
+      # According to https://metacpan.org/pod/Math::Random::ISAAC::XS#COPYRIGHT-AND-LICENSE
+      # the intent is PublicDomain
+      license = lib.licenses.publicDomain;
+    };
+  };
+
   MathRandomMTAuto = buildPerlPackage {
     pname = "Math-Random-MT-Auto";
     version = "6.23";
@@ -22382,6 +22586,19 @@ with self;
     };
   };
 
+  ModuleWant = buildPerlPackage {
+    pname = "Module-Want";
+    version = "0.6";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/Module-Want-0.6.tar.gz";
+      hash = "sha256-xyUkQjT1qncmI/7gDTDz9tnFOaQW3i2wXz7KU7O6Nt4=";
+    };
+    propagatedBuildInputs = [ FilePathTiny TestCarp ];
+    meta = {
+      description = "Check @INC once for modules that you want but may not have";
+    };
+  };
+
   MojoDOM58 = buildPerlPackage {
     pname = "Mojo-DOM58";
     version = "3.001";
@@ -23292,6 +23509,23 @@ with self;
     };
   };
 
+  MooseXClassAttribute = buildPerlPackage {
+    pname = "MooseX-ClassAttribute";
+    version = "0.29";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-ClassAttribute-0.29.tar.gz";
+      hash = "sha256-YUTHfFJ3DU+DHK22yto3ElyAs+T/yyRtp+6dVZIu5yU=";
+    };
+    buildInputs = [ TestFatal TestRequires ];
+    propagatedBuildInputs = [ Moose namespaceautoclean namespaceclean ];
+    meta = {
+      homepage = "http://metacpan.org/release/MooseX-ClassAttribute";
+      description = "Declare class attributes Moose-style";
+      license = lib.licenses.artistic2;
+    };
+  };
+
+
   MooseXStorageFormatJSONpm = buildPerlPackage {
     pname = "MooseX-Storage-Format-JSONpm";
     version = "0.093094";
@@ -23391,6 +23625,21 @@ with self;
     };
   };
 
+  MooXClassAttribute = buildPerlPackage {
+    pname = "MooX-ClassAttribute";
+    version = "0.011";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/MooX-ClassAttribute-0.011.tar.gz";
+      hash = "sha256-wLmKZi7ynJv2X0SknCR6VS6Jhic1oXimVoExgf0NQ/M=";
+    };
+    propagatedBuildInputs = [ ExporterTiny Moo RoleTiny ];
+    meta = {
+      homepage = "https://metacpan.org/release/MooX-ClassAttribute";
+      description = "Declare class attributes Moose-style... but without Moose";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   MooXlate = buildPerlPackage {
     pname = "MooX-late";
     version = "0.100";
@@ -26371,6 +26620,21 @@ with self;
     };
   };
 
+  NumberTolerant = buildPerlPackage {
+    pname = "Number-Tolerant";
+    version = "1.710";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Number-Tolerant-1.710.tar.gz";
+      hash = "sha256-/da5NOoDSk9hdQ8OON1m33xWWvHtiJHu98XM3mBHo84=";
+    };
+    propagatedBuildInputs = [ SubExporter ];
+    meta = {
+      homepage = "https://github.com/rjbs/Number-Tolerant";
+      description = "Tolerance ranges for inexact numbers";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   NumberWithError = buildPerlPackage {
     pname = "Number-WithError";
     version = "1.01";
@@ -27472,6 +27736,121 @@ with self;
     };
   };
 
+  PGObject = buildPerlPackage {
+    pname = "PGObject";
+    version = "2.4.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EI/EINHVERFR/PGObject-2.4.0.tar.gz";
+      hash = "sha256-zrqlPujd6TDNlFlrwfOseR1s4EtD9zITr/GOOiO19r8=";
+    };
+    buildInputs = [ TestException ];
+    propagatedBuildInputs = [ CarpClan DBDPg ListMoreUtils LogAny ];
+    meta = {
+      description = "A toolkit integrating intelligent PostgreSQL dbs into Perl objects";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectSimple = buildPerlPackage {
+    pname = "PGObject-Simple";
+    version = "3.1.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EH/EHUELS/PGObject-Simple-3.1.0.tar.gz";
+      hash = "sha256-9qG1vjnqZw5r62gFR8/qVtDI04Z4I36Z4UVJVg0858M=";
+    };
+    propagatedBuildInputs = [ CarpClan LogAny PGObject ];
+    meta = {
+      description = "Minimalist stored procedure mapper based on LedgerSMB's DBObject";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectSimpleRole = buildPerlPackage {
+    pname = "PGObject-Simple-Role";
+    version = "2.1.1";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EH/EHUELS/PGObject-Simple-Role-2.1.1.tar.gz";
+      hash = "sha256-scoiO8sjkzBA0/8WI66lYr10I/1jZgDo6NqYH4QdvHM=";
+    };
+    # nix-generate-from-cpan did not pick up required TestException dep
+    propagatedBuildInputs = [ CarpClan LogAny Moo TestException PGObjectSimple ];
+    meta = {
+      description = "Moo/Moose mappers for minimalist PGObject framework";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectTypeBigFloat = buildPerlPackage {
+    pname = "PGObject-Type-BigFloat";
+    version = "2.001001";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EH/EHUELS/PGObject-Type-BigFloat-2.001001.tar.gz";
+      hash = "sha256-d0WNl9+MdXvgi5YMqxFKK+sxNVLLJEEjXF6f09CwxVE=";
+    };
+    propagatedBuildInputs = [ PGObject ];
+    meta = {
+      description = "Math::BigFloat wrappers for PGObject classes";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectTypeDateTime = buildPerlPackage {
+    pname = "PGObject-Type-DateTime";
+    version = "2.1.1";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EI/EINHVERFR/PGObject-Type-DateTime-2.1.1.tar.gz";
+      hash = "sha256-UXCgDzbiILMHWZ3FaemhSSZKmUmB6Jz1vLqFQ951n1k=";
+    };
+    propagatedBuildInputs = [ DateTime DateTimeTimeZone PGObject TermTable TestSimple ];
+    meta = {
+      description = "DateTime Wrappers for PGObject";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectTypeByteString = buildPerlPackage {
+    pname = "PGObject-Type-ByteString";
+    version = "1.2.3";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EH/EHUELS/PGObject-Type-ByteString-1.2.3.tar.gz";
+      hash = "sha256-9FG++wsSIQicvAtvYNFApT0uorV6ijXorWi0xft9odU=";
+    };
+    buildInputs = [ FileSlurp ];
+    propagatedBuildInputs = [ DBDPg PGObject RefUtil ];
+    meta = {
+      description = "Wrapper for raw strings mapping to BYTEA columns";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectUtilDBMethod = buildPerlPackage {
+    pname = "PGObject-Util-DBMethod";
+    version = "1.01.000";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EH/EHUELS/PGObject-Util-DBMethod-1.01.000.tar.gz";
+      hash = "sha256-J0zHJ4dO9wEDzzvKiaIGzC2FJD5WolZdErvR7lkbSAQ=";
+    };
+    meta = {
+      description = "Declarative stored procedure <-> object mappings for the PGObject Framework";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  PGObjectUtilDBAdmin = buildPerlPackage {
+    pname = "PGObject-Util-DBAdmin";
+    version = "1.6.2";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EH/EHUELS/PGObject-Util-DBAdmin-1.6.2.tar.gz";
+      hash = "sha256-lMu6KNKVgpYvigwZ7w4GEpjIcpcog0r15AqQHt7kGtY=";
+    };
+    buildInputs = [ PerlCritic PerlCriticStricterSubs TestException ];
+    propagatedBuildInputs = [ CaptureTiny DBDPg DBI LogAny Moo ScopeGuard namespaceclean ];
+    meta = {
+      description = "PostgreSQL Database Management Facilities for PGObject";
+      license = lib.licenses.bsd3;
+    };
+  };
+
   PDFBuilder = buildPerlPackage {
     pname = "PDF-Builder";
     version = "3.025";
@@ -27736,6 +28115,22 @@ with self;
     };
   };
 
+  PerlCriticStricterSubs = buildPerlModule {
+    pname = "Perl-Critic-StricterSubs";
+    version = "0.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PETDANCE/Perl-Critic-StricterSubs-0.08.tar.gz";
+      hash = "sha256-zeFNMUMEKUdE0q3ZIzhrMEf0MLx9Cn0mZAUqTtv8KgM=";
+    };
+    buildInputs = [ TestWarnings ];
+    propagatedBuildInputs = [ FilePathList ListMoreUtils PPI PerlCritic ];
+    meta = {
+      homepage = "http://perlcritic.com";
+      description = "Perl::Critic plugin for stricter subroutine checking";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PerlDestructLevel = buildPerlPackage {
     pname = "Perl-Destruct-Level";
     version = "0.02";
@@ -28080,6 +28475,21 @@ with self;
     };
   };
 
+  PlackBuilderConditionals = buildPerlModule {
+    pname = "Plack-Builder-Conditionals";
+    version = "0.05";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/Plack-Builder-Conditionals-0.05.tar.gz";
+      hash = "sha256-TUyym5kmx76eTL4vnNPUdUJpxcQEaYh0Mx39Gdb6cIs=";
+    };
+    propagatedBuildInputs = [ ListMoreUtils NetCIDRLite Plack ];
+    meta = {
+      homepage = "https://github.com/kazeburo/Plack-Builder-Conditionals";
+      description = "Plack::Builder extension";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PlackMiddlewareAuthDigest = buildPerlModule {
     pname = "Plack-Middleware-Auth-Digest";
     version = "0.05";
@@ -28303,6 +28713,22 @@ with self;
     };
   };
 
+  PlackRequestWithEncoding = buildPerlModule {
+    pname = "Plack-Request-WithEncoding";
+    version = "0.14";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MO/MOZNION/Plack-Request-WithEncoding-0.14.tar.gz";
+      hash = "sha256-+4xC1epaGPx+8Fv2TJolmU/PBZzV0EFFuxENBFj+tAc=";
+    };
+    buildInputs = [ HTTPMessage ModuleBuildTiny ];
+    propagatedBuildInputs = [ HashMultiValue Plack ];
+    meta = {
+      homepage = "https://github.com/moznion/Plack-Request-WithEncoding";
+      description = "Subclass of L<Plack::Request> which supports encoded requests";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PlackTestExternalServer = buildPerlPackage {
     pname = "Plack-Test-ExternalServer";
     version = "0.02";
@@ -30425,6 +30851,22 @@ with self;
     };
   };
 
+  SessionStorageSecure = buildPerlPackage {
+    pname = "Session-Storage-Secure";
+    version = "1.000";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Session-Storage-Secure-1.000.tar.gz";
+      hash = "sha256-WLLwTrpWqZJElLs+3dQmr/p1w93tHFY/gpb8wT+OZms=";
+    };
+    buildInputs = [ NumberTolerant TestDeep TestFatal ];
+    propagatedBuildInputs = [ CryptCBC CryptRijndael CryptURandom MathRandomISAACXS Moo MooXTypesMooseLike SerealDecoder SerealEncoder StringCompareConstantTime namespaceclean ];
+    meta = {
+      homepage = "https://github.com/dagolden/Session-Storage-Secure";
+      description = "Encrypted, expiring, compressed, serialized session data with integrity";
+      license = lib.licenses.asl20;
+    };
+  };
+
   SetInfinite = buildPerlPackage {
     pname = "Set-Infinite";
     version = "0.65";
@@ -31718,6 +32160,32 @@ with self;
     };
   };
 
+  StringUnicodeUTF8 = buildPerlPackage {
+    pname = "String-UnicodeUTF8";
+    version = "0.23";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/String-UnicodeUTF8-0.23.tar.gz";
+      hash = "sha256-NqYZfdb6S482FR3xAIZVyquN799qHo/uql45azbuRVo=";
+    };
+    propagatedBuildInputs = [ BFlags ModuleWant StringUnquotemeta ];
+    meta = {
+      description = "Non-collation related unicode/utf-8 bytes string-type-agnostic utils that work as far back as perl 5.6";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  StringUnquotemeta = buildPerlPackage {
+    pname = "String-Unquotemeta";
+    version = "0.1";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/String-Unquotemeta-0.1.tar.gz";
+      hash = "sha256-kxqvvTsJA5n9wkFtqIFWdkR/MMSaKOGBND9Mfr79rWM=";
+    };
+    meta = {
+      description = "Undo what quotemeta() does, nothing more nothing less";
+    };
+  };
+
   StringUtil = buildPerlModule {
     pname = "String-Util";
     version = "1.34";
@@ -33032,18 +33500,14 @@ with self;
 
   TermTable = buildPerlPackage {
     pname = "Term-Table";
-    version = "0.017";
+    version = "0.024";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/Term-Table-0.017.tar.gz";
-      hash = "sha256-8R20JorYBE9uGhrJU0ygzTrXecQAb/83+uUA25j6yRo=";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Term-Table-0.024.tar.gz";
+      hash = "sha256-UiiFOMOwUUvNK2H2RWhsJWYZ5WpCGumS4rdtMZJ8Ts4=";
     };
-    propagatedBuildInputs = [ Importer ];
     meta = {
       description = "Format a header and rows into a table";
-      license = with lib.licenses; [
-        artistic1
-        gpl1Plus
-      ];
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
@@ -33218,6 +33682,20 @@ with self;
     };
   };
 
+  TestSimple = buildPerlPackage {
+    pname = "Test-Simple";
+    version = "1.302211";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Test-Simple-1.302211.tar.gz";
+      hash = "sha256-wM9pdEE07ML8vSd3rhI70TWGgpWgA02h0DpxJXTNmmI=";
+    };
+    buildInputs = [ TermTable ];
+    meta = {
+      description = "Basic utilities for writing tests";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   Test2Suite = buildPerlPackage {
     pname = "Test2-Suite";
     version = "0.000156";
@@ -33311,6 +33789,20 @@ with self;
     };
   };
 
+  TestAPI = buildPerlPackage {
+    pname = "Test-API";
+    version = "0.010";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Test-API-0.010.tar.gz";
+      hash = "sha256-fmA08OspMU0x0zVIKBBqzidF8hYM08FEOim2j1PKIxM=";
+    };
+    meta = {
+      homepage = "https://github.com/dagolden/Test-API";
+      description = "Test a list of subroutines provided by a module";
+      license = lib.licenses.asl20;
+    };
+  };
+
   TestAssert = buildPerlModule {
     pname = "Test-Assert";
     version = "0.0504";
@@ -33408,6 +33900,18 @@ with self;
     };
   };
 
+  TestCarp = buildPerlPackage {
+    pname = "Test-Carp";
+    version = "0.2";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/Test-Carp-0.2.tar.gz";
+      hash = "sha256-jQ6o7evIGzukEorY7yI4t2oZk9tdQ0dYzq7DNreudDw=";
+    };
+    meta = {
+      description = "Test your code for calls to Carp functions";
+    };
+  };
+
   TestCheckDeps = buildPerlPackage {
     pname = "Test-CheckDeps";
     version = "0.010";
@@ -34106,6 +34610,19 @@ with self;
     };
   };
 
+  TestLib = buildPerlPackage {
+    pname = "Test-Lib";
+    version = "0.003";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Test-Lib-0.003.tar.gz";
+      hash = "sha256-2EtI2SVny6PQr7HoF1qrg2v6ioOOGayQgMq8Lj+dyfU=";
+    };
+    meta = {
+      description = "Use libraries from a t/lib directory";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   TestLWPUserAgent = buildPerlPackage {
     pname = "Test-LWP-UserAgent";
     version = "0.036";
@@ -37275,6 +37792,19 @@ with self;
     };
   };
 
+  UnicodeRegexSet = buildPerlPackage {
+    pname = "Unicode-Regex-Set";
+    version = "0.04";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SA/SADAHIRO/Unicode-Regex-Set-0.04.tar.gz";
+      hash = "sha256-aJu9nQmVS/H1rZKG6qO63F+v6Hf6pQcXueaClLAVTQw=";
+    };
+    meta = {
+      description = "Subtraction and Intersection of Character Sets in Unicode Regular Expressions";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   UnicodeString = buildPerlPackage {
     pname = "Unicode-String";
     version = "2.10";
@@ -39277,7 +39807,6 @@ with self;
   TextTabsWrap = null; # part of Perl 5.22
   DigestSHA = null;
   "if" = null;
-  TestSimple = null;
   AttributeHandlers = null; # part of Perl 5.26
   base = null; # part of Perl 5.26
   CPANMeta = null; # part of Perl 5.26
