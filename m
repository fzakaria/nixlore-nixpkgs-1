From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 04:26:08 +0000
Message-ID: <413095.rc2120015131@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2120015131
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'add_subdirectory(Source/Shared/ffmpeg)' '# add_subdirectory(Source/Shared/ffmpeg) - using system FFmpeg' \
> +      --replace-fail 'target_link_libraries(play.file_tilde PRIVATE ffmpeg)' 'target_link_libraries(play.file_tilde PRIVATE avformat avcodec avutil swresample z)' \
> +      --replace-fail 'target_link_libraries(streamin_tilde PRIVATE ffmpeg)' 'target_link_libraries(streamin_tilde PRIVATE avformat avcodec avutil swresample z)' \
> +      --replace-fail 'target_link_libraries(streamout_tilde PRIVATE ffmpeg)' 'target_link_libraries(streamout_tilde PRIVATE avformat avcodec avutil swresample z)' \
> +      --replace-fail 'target_link_libraries(sfload PRIVATE ffmpeg)' 'target_link_libraries(sfload PRIVATE avformat avcodec avutil swresample z)' \
> +      --replace-fail 'target_link_libraries(sfinfo PRIVATE ffmpeg)' 'target_link_libraries(sfinfo PRIVATE avformat avcodec avutil swresample z)'

[nitpick] The preConfigure block contains several similar substituteInPlace calls. Consider consolidating these repetitive substitutions into a loop or a helper function to improve maintainability.
```suggestion
    substitutions=(
      "add_subdirectory(Source/Shared/ffmpeg) # add_subdirectory(Source/Shared/ffmpeg) - using system FFmpeg"
      "target_link_libraries(play.file_tilde PRIVATE ffmpeg) target_link_libraries(play.file_tilde PRIVATE avformat avcodec avutil swresample z"
      "target_link_libraries(streamin_tilde PRIVATE ffmpeg) target_link_libraries(streamin_tilde PRIVATE avformat avcodec avutil swresample z"
      "target_link_libraries(streamout_tilde PRIVATE ffmpeg) target_link_libraries(streamout_tilde PRIVATE avformat avcodec avutil swresample z"
      "target_link_libraries(sfload PRIVATE ffmpeg) target_link_libraries(sfload PRIVATE avformat avcodec avutil swresample z"
      "target_link_libraries(sfinfo PRIVATE ffmpeg) target_link_libraries(sfinfo PRIVATE avformat avcodec avutil swresample z"
    )
    for substitution in "${substitutions[@]}"; do
      substituteInPlace CMakeLists.txt --replace-fail ${substitution}
    done
```
