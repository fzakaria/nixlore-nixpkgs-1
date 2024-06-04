From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 04 Jun 2024 06:45:46 +0000
Message-ID: <270372.c2146735147@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2146735147
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why CI is failing, it seems to work fine locally

Damn, I missed that. Why are they showing up as "neutral" rather than failed?

Looks like the problem might be this:

> [xUnit.net 00:00:00.12] NexusMods.Games.BethesdaGameStudios.Tests: Exception filtering tests: Incorrect format for TestCaseFilter Error: Invalid Condition 'FullyQualifiedName!=NexusMods.UI.Tests.ImageCacheTests.Test_LoadAndCache_ImageStoredFileFullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar'. Specify the correct format and try again. Note that the incorrect format can lead to no test getting executed.

How do I tell which exact command OfBorg ran?

Update: Fixed! I had to override precedence in the `lib.strings.intersperse` call to ensure that there is an "&" character between the mandatory filters and the optional one.
