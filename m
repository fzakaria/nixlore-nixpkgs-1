From: "samchouse" <samchouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cider-2: music stops playing after 30s and won't restart
Date: Sun, 20 Apr 2025 15:51:25 +0000
Message-ID: <400355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400355
X-GitHub-Login: samchouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I open the app, I can play 30s of a song before the music stops. After the music stops nothing else will play. The timestamp just does not move after that. It works fine on Ubuntu using the same appimage file.

### Steps to reproduce

1. Open the app on and update to the latest version
2. Play a song
3. It stops with the following error in the console.

### Expected behaviour

Music does not stop

### Screenshots

![Image](https://github.com/user-attachments/assets/ed38ef7c-ea1f-4b92-a179-244f38de575c)

### Relevant log output

```console
3735070:0420/123652.291858:VERBOSE1:media_stream_manager.cc(1517)] audio::OS::Play() [controller=0x2744001341B8]
[3735070:0420/123652.291886:VERBOSE1:media_stream_manager.cc(1517)] AOC::Play([state=created]) [this=0x2744001341B8]
[3735070:0420/123652.291909:VERBOSE1:media_stream_manager.cc(1517)] AOC::StartStream => (state=playing) [this=0x2744001341B8]
[3735181:0420/123653.033020:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/8d0b13b2c76371ba_0": No such file or directory (2)
[3735181:0420/123653.033117:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/8d0b13b2c76371ba_1": No such file or directory (2)
[3735181:0420/123653.033145:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/8d0b13b2c76371ba_s": No such file or directory (2)
[3735070:0420/123653.039203:INFO:CONSOLE(15)] "rewriting webRequest body for HIGH (256kbps) quality [object Object]", source: http://localhost:10767/assets/clientGlobals-8Qe8yXs3.js (15)
[3735181:0420/123653.080800:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/8d0b13b2c76371ba_0": No such file or directory (2)
[3735181:0420/123653.080870:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/8d0b13b2c76371ba_1": No such file or directory (2)
[3735181:0420/123653.080917:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/8d0b13b2c76371ba_s": No such file or directory (2)
[3735070:0420/123653.085477:INFO:CONSOLE(15)] "rewriting webRequest body for HIGH (256kbps) quality [object Object]", source: http://localhost:10767/assets/clientGlobals-8Qe8yXs3.js (15)
[3735209:0420/123653.095379:VERBOSE1:webrtc_logging.cc(35)] [WA]AH::AudioHandler ({sample_rate=96000}) [type=ConvolverNode, this=0x76C038B4620]
[3735209:0420/123653.095551:VERBOSE1:webrtc_logging.cc(35)] [WA]AH::AudioHandler ({sample_rate=96000}) [type=GainNode, this=0x76C04176A00]
[3735209:0420/123653.095599:VERBOSE1:webrtc_logging.cc(35)] [WA]AN::connect ({output=[index:0, type:ConvolverNode, handler:0x76C038B4620]} --> {input=[index:0, type:GainNode, handler:0x76C04176A00]})
[3735181:0420/123653.096243:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://amp-api.music.apple.com/v1/catalog/ca/songs/1448549292?l=en-CA&platform=web&art%5Burl%5D=f
[3735181:0420/123653.096820:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: http://localhost:10767/cideraudio/impulses/CAP_256_FINAL_48k_2025.wav
[3735070:0420/123653.097090:INFO:CONSOLE(250)] "[Cider][Audio] CAP Adaptive - 256kbps (v147)", source: http://localhost:10767/assets/mksystem-B2SadXSe.js (250)
[3735181:0420/123653.098520:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rphq.aac.wa.m3u8
[3735181:0420/123653.107239:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://amp-api.music.apple.com/v1/catalog/ca/songs/1448549292?l=en-CA&platform=web&art%5Burl%5D=f&fields=artwork&format%5Bresources%5D=map
[3735181:0420/123653.107354:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/02/99/42/0299426a-4546-c556-cb33-fc32e441833f/06_HTD3_SOUNDTRACK_KA_DIGI_PL_F01_112718.jpg/48x48bb.jpg
[3735181:0420/123653.107556:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://amp-api.music.apple.com/v1/catalog/ca/songs/1448549292?l=en-CA&platform=web&art%5Burl%5D=f&include=albums%2Clibrary%2Cartists&extend=inFavorites&extend%5Balbums%5D=editorialArtwork%2CeditorialVideo%2Coffers
[3735070:0420/123653.155395:INFO:CONSOLE(17)] "[Cider][Audio][SoundCheck] https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/f4/fa/9b/f4fa9b08-9d49-6fa5-ec5f-bfffda050afb/mzaf_10067948574648659135.plus.aac.ep.m4a", source: http://localhost:10767/assets/mksystem-B2SadXSe.js (17)
[3735181:0420/123653.155585:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/f4/fa/9b/f4fa9b08-9d49-6fa5-ec5f-bfffda050afb/mzaf_10067948574648659135.plus.aac.ep.m4a
[3735070:0420/123653.320164:INFO:CONSOLE(327)] "%c[MusicKit]%c[nowPlayingItemDidChange:fetchArtwork] color: #006DEB; font-weight: bold; color: #ff003C; font-weight: bold; MusicKit artwork https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/02/99/42/0299426a-4546-c556-cb33-fc32e441833f/06_HTD3_SOUNDTRACK_KA_DIGI_PL_F01_112718.jpg/640x640sr.jpg", source: http://localhost:10767/assets/index-DWwCbtz_.js (327)
[3735181:0420/123653.329532:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://amp-api.music.apple.com/v1/catalog/ca/songs/1448549292?l=en-CA&platform=web&art%5Burl%5D=f&fields%5Balbums%5D=editorialVideo&format%5Bresources%5D=map&include=albums&omit%5Bresource%5D=autos
[3735181:0420/123653.329682:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/02/99/42/0299426a-4546-c556-cb33-fc32e441833f/06_HTD3_SOUNDTRACK_KA_DIGI_PL_F01_112718.jpg/512x512sr.jpg
[3735070:0420/123653.420618:INFO:CONSOLE(327)] "Queue hash updated to  -557716670", source: http://localhost:10767/assets/index-DWwCbtz_.js (327)
[3735070:0420/123653.527736:VERBOSE1:bus.cc(720)] Requested to remove an unknown filter function: 1 with associated data: 0x387c0a1e97a0
[3735181:0420/123653.530133:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123653.553648:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://play.itunes.apple.com/WebObjects/MZPlay.woa/wa/widevineCert?t=1745167013553
[3735181:0420/123653.672387:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123653.769146:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735209:0420/123653.798929:VERBOSE1:modulator_impl_base.cc(139)] "Import Map: \"http://localhost:10767/assets/MP4Parser-CXk9T6vX.js\" matches with no entries and thus is not mapped."
[3735181:0420/123653.799119:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: http://localhost:10767/assets/MP4Parser-CXk9T6vX.js
[3735070:0420/123653.801170:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Code Cache/js/0881f7652abc007c_1": No such file or directory (2)
[3735070:0420/123653.801192:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Code Cache/js/0881f7652abc007c_s": No such file or directory (2)
[3735209:0420/123653.801707:VERBOSE1:modulator_impl_base.cc(139)] "Import Map: \"http://localhost:10767/assets/mksystem-B2SadXSe.js\" matches with no entries and thus is not mapped."
[3735209:0420/123653.801723:VERBOSE1:modulator_impl_base.cc(139)] "Import Map: \"http://localhost:10767/assets/index-DWwCbtz_.js\" matches with no entries and thus is not mapped."
[3735070:0420/123653.806275:INFO:CONSOLE(17)] "[Cider][Audio][SoundCheck]  00001297 00001448 00008A2F 00009AB8 0002186B 000222D9 000076C1 000076C1 0000BE06 0000A96F", source: http://localhost:10767/assets/mksystem-B2SadXSe.js (17)
[3735070:0420/123653.806307:INFO:CONSOLE(17)] "[Cider][MaikiwiSoundCheck] Peak Gain: '-0.65' dB | Adjusting '-2.35' dB", source: http://localhost:10767/assets/mksystem-B2SadXSe.js (17)
[3735070:0420/123653.806321:INFO:CONSOLE(17)] "[Cider][Audio][SoundCheck] SoundCheck success", source: http://localhost:10767/assets/mksystem-B2SadXSe.js (17)
[3735181:0420/123653.809725:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123653.844048:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123653.853882:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://play.itunes.apple.com/WebObjects/MZPlay.woa/wa/acquireWebPlaybackLicense
[3735181:0420/123653.903528:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123653.942785:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.008515:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.075747:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.113852:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.122700:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/3701392ba8f5a4c0_0": No such file or directory (2)
[3735181:0420/123654.122808:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/3701392ba8f5a4c0_1": No such file or directory (2)
[3735181:0420/123654.122852:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/3701392ba8f5a4c0_s": No such file or directory (2)
[3735181:0420/123654.151440:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.195253:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.227762:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735070:0420/123654.231012:VERBOSE1:bus.cc(720)] Requested to remove an unknown filter function: 1 with associated data: 0x387c0a1e95e0
[3735181:0420/123654.234160:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://universal-activity-service.itunes.apple.com/play
[3735181:0420/123654.263444:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.308513:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.349575:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.413224:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.531804:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.576228:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.624922:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123654.682055:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://aod-ssl.itunes.apple.com/itunes-assets/Music124/v4/bb/76/bc/bb76bcec-75b0-9fc2-4f59-4ee210c4add5/mzaf_A1448549292.rmhq.aac.wa.mp4
[3735181:0420/123655.137311:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/b4bf193b27d3eb37_0": No such file or directory (2)
[3735181:0420/123655.137433:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/b4bf193b27d3eb37_1": No such file or directory (2)
[3735181:0420/123655.137469:VERBOSE1:file_util_posix.cc(310)] Cannot stat "/home/sam/.config/sh.cider.genten/Cache/Cache_Data/b4bf193b27d3eb37_s": No such file or directory (2)
[3735070:0420/123657.291320:VERBOSE1:media_stream_manager.cc(1517)] AOC::WedgeCheck => (stream is alive) [this=0x2744001341B8]
[3735070:0420/123707.302512:VERBOSE1:media_stream_manager.cc(1517)] AOC::OnMoreData => (average audio level=-40.68 dBFS) [this=0x2744001341B8]
[3735070:0420/123722.297307:INFO:CONSOLE(1)] "[MusicKit Task] Stopping background refresh", source: http://localhost:10767/assets/mktasks-B8Zt9IDJ.js (1)
[3735070:0420/123722.321075:VERBOSE1:media_stream_manager.cc(1517)] AOC::OnMoreData => (average audio level=-42.76 dBFS) [this=0x2744001341B8]
[3735471:0420/123725.144725:ERROR:output_device_mixer_impl.cc(174)] MixableOutputStream: Error during independent playback
[3735471:0420/123725.145230:ERROR:pulse_util.cc(385)] pa_operation is nullptr.
[3735471:0420/123725.145295:ERROR:pulse_util.cc(385)] pa_operation is nullptr.
[3735209:0420/123725.145371:VERBOSE1:webrtc_logging.cc(35)] [WA]RWADI::NotifyRenderError
[3735471:0420/123725.145383:ERROR:pulse_util.cc(385)] pa_operation is nullptr.
[3735209:0420/123725.145477:VERBOSE1:webrtc_logging.cc(35)] [WA]AC::HandleRenderError  [state=running sink_descriptor_=, sink_id_given_=false]
[3735070:0420/123725.145518:VERBOSE1:media_stream_manager.cc(1517)] AOC::OnError({type=Unknown} [state=playing]) [this=0x2744001341B8]
[3735209:0420/123725.145561:VERBOSE1:webrtc_logging.cc(35)] [WA]AD::Stop  [state=running]
[3735209:0420/123725.145601:VERBOSE1:webrtc_logging.cc(35)] [WA]RWADI::Stop
[3735070:0420/123725.145621:VERBOSE1:media_stream_manager.cc(1517)] audio::OS::OnControllerError() [controller=0x2744001341B8]
[3735070:0420/123725.145830:VERBOSE1:media_stream_manager.cc(1517)] PAOS::Stop() [this=0x274400031d00]
[3735070:0420/123725.145968:INFO:CONSOLE(0)] "The AudioContext encountered an error from the audio device or the WebAudio renderer.", source: http://localhost:10767/index.html#/am/library/songs (0)
[3735070:0420/123725.146310:VERBOSE1:media_stream_manager.cc(1517)] PAOS::Close() [this=0x274400031d00]
[3735070:0420/123725.146836:VERBOSE1:media_stream_manager.cc(1517)] AOC::Close([state=playing]) [this=0x2744001341B8]
[3735070:0420/123725.146997:VERBOSE1:media_stream_manager.cc(1517)] AOC::StopStream => (duration=32 sec) [this=0x2744001341B8]
[3735070:0420/123725.147095:VERBOSE1:media_stream_manager.cc(1517)] AOC::StopStream => (error_during_callback=true) [this=0x2744001341B8]
[3735070:0420/123725.147123:VERBOSE1:media_stream_manager.cc(1517)] AOC::StopStream => (average audio level=-40.01 dBFS) [this=0x2744001341B8]
[3735070:0420/123725.147144:VERBOSE1:media_stream_manager.cc(1517)] AOC::Close => (state=closed) [this=0x2744001341B8]
[3735070:0420/123725.147163:VERBOSE1:media_stream_manager.cc(1517)] ASR: number of detected audio glitches: 0 out of 1492
[3735070:0420/123727.145611:VERBOSE1:bus.cc(720)] Requested to remove an unknown filter function: 1 with associated data: 0x387c000cc540
[3735070:0420/123727.172959:INFO:CONSOLE(1)] "[MusicKit Task] Starting background refresh", source: http://localhost:10767/assets/mktasks-B8Zt9IDJ.js (1)
[3735181:0420/123727.613803:VERBOSE1:network_delegate.cc(37)] NetworkDelegate::NotifyBeforeURLRequest: https://universal-activity-service.itunes.apple.com/play
[3735070:0420/123727.634157:VERBOSE1:bus.cc(720)] Requested to remove an unknown filter function: 1 with associated data: 0x387c045dce00
```
The important logs seem to be:
```console
[3836619:0420/132602.516937:ERROR:output_device_mixer_impl.cc(174)] MixableOutputStream: Error during independent playback
[3836619:0420/132602.517333:ERROR:pulse_util.cc(385)] pa_operation is nullptr.
[3836619:0420/132602.517368:ERROR:pulse_util.cc(385)] pa_operation is nullptr.
[3836619:0420/132602.517417:ERROR:pulse_util.cc(385)] pa_operation is nullptr.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@itsvic-dev 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400355
