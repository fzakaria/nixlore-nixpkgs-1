From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.9.2 -> 0.10.2
Date: Wed, 30 Apr 2025 15:35:29 +0000
Message-ID: <403082.c2842400995@nixpkgs.nixlore.dev>
In-Reply-To: <403082@nixpkgs.nixlore.dev>
References: <403082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403082#issuecomment-2842400995
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, when running the app and clicking `guest` I get this exception:
```
NexusMods.Paths.Utilities.PathException: Relative paths can't be rooted: `/archive/pc/mod/LoadBegone2.archive`
   at NexusMods.Paths.Utilities.PathHelpers.AssertIsRooted(ReadOnlySpan`1 input, Boolean shouldBeRooted)
   at NexusMods.Paths.RelativePath..ctor(String path)
   at NexusMods.Paths.RelativePath.FromUnsanitizedInput(ReadOnlySpan`1 path)
   at NexusMods.Abstractions.GameLocators.GamePathParentAttribute.FromLowLevel(ValueTuple`3 value, AttributeResolver resolver) in /build/NexusMods.App/src/Abstractions/NexusMods.Abstractions.GameLocators/GamePath.cs:line 172
   at NexusMods.MnemonicDB.Abstractions.Attribute`3.ReadValue(ReadOnlySpan`1 span, ValueTag tag, AttributeResolver resolver)
   at NexusMods.MnemonicDB.Abstractions.IndexSegments.EntitySegment.TryGetValue[TAttribute,TValueType](TAttribute attr, Int32 i, TValueType& value)
   at NexusMods.MnemonicDB.Abstractions.IndexSegments.EntitySegment.TryGetValue[TAttribute,TValueType](TAttribute attr, AttributeId id, TValueType& value)
   at NexusMods.MnemonicDB.Abstractions.Attributes.ScalarAttribute`3.Get[T](T entity)
   at NexusMods.Abstractions.Loadouts.LoadoutItemWithTargetPath.ReadOnly.get_TargetPath() in /build/NexusMods.App/src/Abstractions/NexusMods.Abstractions.Loadouts/obj/Release/net9.0/NexusMods.MnemonicDB.SourceGenerator/NexusMods.MnemonicDB.SourceGenerator.ModelGenerator/NexusMods_Abstractions_Loadouts_LoadoutItemWithTargetPath.Generated.cs:line 325
   at NexusMods.Abstractions.Loadouts.Synchronizers.ALoadoutSynchronizer.BuildSyncTree(IEnumerable`1 currentState, IEnumerable`1 previousState, ReadOnly loadout) in /build/NexusMods.App/src/Abstractions/NexusMods.Abstractions.Loadouts.Synchronizers/ALoadoutSynchronizer.cs:line 221
   at NexusMods.Abstractions.Loadouts.Synchronizers.ALoadoutSynchronizer.LoadoutToDiskDiff(ReadOnly loadout, Entities`1 previousDiskState, Entities`1 lastScannedDiskState) in /build/NexusMods.App/src/Abstractions/NexusMods.Abstractions.Loadouts.Synchronizers/ALoadoutSynchronizer.cs:line 1061
   at NexusMods.DataModel.Synchronizer.SynchronizerService.GetApplyDiffTree(LoadoutId loadoutId) in /build/NexusMods.App/src/NexusMods.DataModel/Synchronizer/SynchronizerService.cs:line 52
   at NexusMods.App.UI.Controls.Trees.DiffTreeViewModel.Refresh() in /build/NexusMods.App/src/NexusMods.App.UI/Controls/Trees/DiffTreeViewModel.cs:line 67
   at NexusMods.App.UI.Pages.Diff.ApplyDiff.ApplyDiffViewModel.Refresh(DiffTreeViewModel diffTreeViewModel) in /build/NexusMods.App/src/NexusMods.App.UI/Pages/Diff/ApplyDiff/ApplyDiffViewModel.cs:line 60
   at NexusMods.App.UI.Pages.Diff.ApplyDiff.ApplyDiffViewModel.Initialize(LoadoutId loadoutId) in /build/NexusMods.App/src/NexusMods.App.UI/Pages/Diff/ApplyDiff/ApplyDiffViewModel.cs:line 55
   at NexusMods.App.UI.Pages.Diff.ApplyDiff.ApplyDiffPageFactory.CreateViewModel(ApplyDiffPageContext context) in /build/NexusMods.App/src/NexusMods.App.UI/Pages/Diff/ApplyDiff/ApplyDiffPage.cs:line 32
   at NexusMods.App.UI.WorkspaceSystem.IPageFactory`2.NexusMods.App.UI.WorkspaceSystem.IPageFactory.Create(IPageFactoryContext context) in /build/NexusMods.App/src/NexusMods.App.UI/WorkspaceSystem/Page/IPageFactory.cs:line 45
   at NexusMods.App.UI.WorkspaceSystem.PageFactoryController.Create(PageData pageData, WindowId windowId, WorkspaceId workspaceId, PanelId panelId, Optional`1 tabId) in /build/NexusMods.App/src/NexusMods.App.UI/WorkspaceSystem/Page/PageFactoryController.cs:line 48
   at NexusMods.App.UI.WorkspaceSystem.PanelViewModel.<>c__DisplayClass60_0.<FromData>b__0(IExtendedList`1 updater) in /build/NexusMods.App/src/NexusMods.App.UI/WorkspaceSystem/Panel/PanelViewModel.cs:line 254
```
Not sure if its an upstream bug or a packaging issue. Asking on their discord.
