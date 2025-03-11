From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.7.3 -> 0.8.2
Date: Tue, 11 Mar 2025 15:04:05 +0000
Message-ID: <388999.rc1989500115@nixpkgs.nixlore.dev>
In-Reply-To: <388999.patch.5830a4ea7db0@nixpkgs.nixlore.dev>
References: <388999@nixpkgs.nixlore.dev> <388999.patch.5830a4ea7db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388999#discussion_r1989500115
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -140,6 +140,13 @@ buildDotnetModule (finalAttrs: {
> [...]
>        "NexusMods.Networking.ModUpdates.Tests.PerFeedCacheUpdaterTests.Constructor_WithItemsFromDifferentGames_ShouldThrowArgumentException_InDebug"
> +
> +      # Require networking but aren't marked as RequiresNetworking=True
> +      "NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase"
> +      "NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0001_ConvertTimestamps.OldTimestampsAreInRange"
> +      "NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0003_FixDuplicates.No_Duplicates"
> +      "NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0004_RemoveGameFiles.Test"
> +      "NexusMods.Games.StardewValley.Tests.SMAPIGameVersionDiagnosticEmitterTests.Test_TryGetLastSupportedSMAPIVersion"

Ah, I see. According to https://github.com/Nexus-Mods/NexusMods.App/pull/1222#issuecomment-2060687094, `RequiresNetworking` is just poorly named. The trait is actually only supposed to apply to tests that require the Nexus Mods API, not networking more generally.
