From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crunchy-cli: 3.0.0-dev.10 -> 3.2.2
Date: Tue, 09 Jan 2024 19:15:51 +0000
Message-ID: <279881.c1883636174@nixpkgs.nixlore.dev>
In-Reply-To: <279881@nixpkgs.nixlore.dev>
References: <279881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279881#issuecomment-1883636174
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build error:
```console
$ nix build .#crunchy-cli
note: keeping build directory '/private/tmp/nix-build-crunchy-cli-3.2.2.drv-7'
error: builder for '/nix/store/3y79ivapjvmw4an27kq2dm5hzhp3678h-crunchy-cli-3.2.2.drv' failed with exit code 101;
       last 10 log lines:
       >    |     |
       >    |     `async` because of this
       >    |
       >    = note: `async` trait functions are not currently supported
       >    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
       >    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information
       >
       > For more information about this error, try `rustc --explain E0706`.
       > error: could not compile `crunchy-cli-core` (lib) due to 30 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/3y79ivapjvmw4an27kq2dm5hzhp3678h-crunchy-cli-3.2.2.drv'.
```
'nix log /nix/store/3y79ivapjvmw4an27kq2dm5hzhp3678h-crunchy-cli-3.2.2.drv'
```console
$ nix log /nix/store/3y79ivapjvmw4an27kq2dm5hzhp3678h-crunchy-cli-3.2.2.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/3y79ivapjvmw4an27kq2dm5hzhp3678h-crunchy-cli-3.2.2.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/q4815d36dmfq29wzbrwjd6611d3l3dvg-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-crunchy-cli-3.2.2.drv-7/source/Cargo.lock and /private/tmp/nix-build-crunchy-cli-3.2.2.drv-7/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/>
   Compiling libc v0.2.152
   Compiling proc-macro2 v1.0.76
   Compiling unicode-ident v1.0.12
   Compiling autocfg v1.1.0
   Compiling serde v1.0.195
   Compiling version_check v0.9.4
   Compiling rustix v0.38.28
   Compiling typenum v1.17.0
   Compiling fnv v1.0.7
   Compiling core-foundation-sys v0.8.6
   Compiling strsim v0.10.0
   Compiling cfg-if v1.0.0
   Compiling memchr v2.7.1
   Compiling pin-project-lite v0.2.13
   Compiling itoa v1.0.10
   Compiling thiserror v1.0.56
   Compiling httparse v1.8.0
   Compiling bytes v1.5.0
   Compiling generic-array v0.14.7
   Compiling slab v0.4.9
   Compiling num-traits v0.2.17
   Compiling native-tls v0.2.11 (https://github.com/crunchy-labs/rust-not-so-native-tls.git?rev=fdba246#fdba246a)
   Compiling ident_case v1.0.1
   Compiling rustls v0.21.10
   Compiling time-core v0.1.2
   Compiling cookie v0.16.2
   Compiling tinyvec_macros v0.1.1
   Compiling serde_json v1.0.111
   Compiling system-configuration-sys v0.5.0
   Compiling futures-core v0.3.30
   Compiling time-macros v0.2.16
   Compiling bitflags v2.4.1
   Compiling tinyvec v1.6.0
   Compiling once_cell v1.19.0
   Compiling fs-err v2.11.0
   Compiling tracing-core v0.1.32
   Compiling futures-io v0.3.30
   Compiling unicode-bidi v0.3.14
   Compiling quote v1.0.35
   Compiling syn v2.0.48
   Compiling unicode-normalization v0.1.22
   Compiling iana-time-zone v0.1.59
   Compiling futures-task v0.3.30
   Compiling percent-encoding v2.3.1
   Compiling cc v1.0.83
   Compiling socket2 v0.5.5
   Compiling mio v0.8.10
   Compiling num_cpus v1.16.0
   Compiling errno v0.3.8
   Compiling getrandom v0.2.12
   Compiling untrusted v0.9.0
   Compiling pin-utils v0.1.0
   Compiling spin v0.9.8
   Compiling core-foundation v0.9.4
   Compiling http v0.2.11
   Compiling bitflags v1.3.2
   Compiling equivalent v1.0.1
   Compiling futures-sink v0.3.30
   Compiling hashbrown v0.14.3
   Compiling portable-atomic v1.6.0
   Compiling ring v0.17.7
   Compiling form_urlencoded v1.2.1
   Compiling security-framework-sys v2.9.1
   Compiling indexmap v2.1.0
   Compiling fastrand v2.0.1
   Compiling heck v0.4.1
   Compiling try-lock v0.2.5
   Compiling base64 v0.21.6
   Compiling utf8parse v0.2.1
   Compiling log v0.4.20
   Compiling powerfmt v0.2.0
   Compiling anstyle-parse v0.2.3
   Compiling want v0.3.1
   Compiling tempfile v3.9.0
   Compiling deranged v0.3.11
   Compiling security-framework v2.9.2
   Compiling http-body v0.4.6
   Compiling block-padding v0.3.3
   Compiling idna v0.5.0
   Compiling futures-channel v0.3.30
   Compiling darling_core v0.20.3
   Compiling lazy_static v1.4.0
   Compiling anstyle-query v1.0.2
   Compiling colorchoice v1.0.0
   Compiling async-trait v0.1.77
   Compiling ryu v1.0.16
   Compiling tower-service v0.3.2
   Compiling anyhow v1.0.79
   Compiling anstyle v1.0.4
   Compiling minimal-lexical v0.2.1
   Compiling httpdate v1.0.3
   Compiling anstream v0.6.5
   Compiling nom v7.1.3
   Compiling time v0.3.31
   Compiling url v2.5.0
   Compiling inout v0.1.3
   Compiling crypto-common v0.1.6
   Compiling idna v0.3.0
   Compiling aho-corasick v1.1.2
   Compiling regex-syntax v0.8.2
   Compiling matches v0.1.10
   Compiling psl-types v2.0.11
   Compiling clap_lex v0.6.0
   Compiling publicsuffix v2.2.3
   Compiling clap_builder v4.4.14
   Compiling serde_derive v1.0.195
   Compiling tokio-macros v2.2.0
   Compiling tracing-attributes v0.1.27
   Compiling futures-macro v0.3.30
   Compiling thiserror-impl v1.0.56
   Compiling darling_macro v0.20.3
   Compiling clap_derive v4.4.7
   Compiling tokio v1.35.1
   Compiling darling v0.20.3
   Compiling futures-util v0.3.30
   Compiling tracing v0.1.40
   Compiling serde_with_macros v3.4.0
   Compiling crunchyroll-rs-internal v0.8.2
   Compiling regex-automata v0.4.3
   Compiling sct v0.7.1
   Compiling rustls-webpki v0.101.7
   Compiling smart-default v0.7.1
   Compiling idna v0.2.3
   Compiling cipher v0.4.4
   Compiling unicode-width v0.1.11
   Compiling tokio-util v0.7.10
   Compiling tokio-native-tls v0.3.1
   Compiling h2 v0.3.22
   Compiling either v1.9.0
   Compiling tokio-socks v0.5.1
   Compiling tokio-rustls v0.24.1
   Compiling chrono v0.4.31
   Compiling base64-serde v0.7.0
   Compiling serde_urlencoded v0.7.1
   Compiling quick-xml v0.31.0
   Compiling serde_path_to_error v0.1.15
   Compiling serde_with v3.4.0
   Compiling console v0.15.7
   Compiling cookie_store v0.16.2
   Compiling regex v1.10.2
   Compiling hyper v0.14.28
   Compiling crunchy-cli-core v3.2.2 (/private/tmp/nix-build-crunchy-cli-3.2.2.drv-7/source/crunchy-cli-core)
   Compiling system-configuration v0.5.1
   Compiling clap v4.4.14
   Compiling iso8601 v0.6.1
   Compiling rustls-pemfile v1.0.4
   Compiling xattr v1.2.0
   Compiling cpufeatures v0.2.12
   Compiling encoding_rs v0.8.33
   Compiling rustls-pki-types v1.1.0
   Compiling option-ext v0.2.0
   Compiling ipnet v2.9.0
   Compiling mime v0.3.17
   Compiling webpki-roots v0.25.3
   Compiling webpki-roots v0.26.0
   Compiling dirs-sys v0.4.1
   Compiling dash-mpd v0.14.7
   Compiling aes v0.8.3
   Compiling hyper-tls v0.5.0
   Compiling hyper-rustls v0.24.2
   Compiling reqwest v0.11.23
   Compiling m3u8-rs v5.0.5
   Compiling cbc v0.1.2
   Compiling derive_setters v0.1.6
   Compiling nix v0.27.1
   Compiling number_prefix v0.4.0
   Compiling shell-words v1.1.0
   Compiling futures-timer v3.0.2
   Compiling indicatif v0.17.7
   Compiling dialoguer v0.11.0
   Compiling async-speed-limit v0.4.1
   Compiling crunchyroll-rs v0.8.2
   Compiling ctrlc v3.4.2
   Compiling dirs v5.0.1
   Compiling serde_plain v1.0.2
   Compiling fs2 v0.4.3
   Compiling sys-locale v0.3.1
   Compiling roff v0.2.1
   Compiling shlex v1.2.0
   Compiling clap_mangen v0.2.16
   Compiling clap_complete v4.4.6
error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/command.rs:178:5
    |
178 |     async fn execute(self, ctx: Context) -> Result<()> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/archive/filter.rs:52:5
   |
52 |     async fn visit_series(&mut self, series: Series) -> Result<Vec<Season>> {
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:123:5
    |
123 |     async fn visit_season(&mut self, mut season: Season) -> Result<Vec<Episode>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:245:5
    |
245 |     async fn visit_episode(&mut self, mut episode: Episode) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:368:5
    |
368 |     async fn visit_movie_listing(&mut self, movie_listing: MovieListing) -> Result<Vec<Movie>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:372:5
    |
372 |     async fn visit_movie(&mut self, movie: Movie) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:376:5
    |
376 |     async fn visit_music_video(&mut self, music_video: MusicVideo) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:380:5
    |
380 |     async fn visit_concert(&mut self, concert: Concert) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/archive/filter.rs:384:5
    |
384 |     async fn finish(self, input: Vec<Self::T>) -> Result<Self::Output> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/command.rs:171:5
    |
171 |     async fn execute(self, ctx: Context) -> Result<()> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/download/filter.rs:44:5
   |
44 |     async fn visit_series(&mut self, series: Series) -> Result<Vec<Season>> {
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:110:5
    |
110 |     async fn visit_season(&mut self, season: Season) -> Result<Vec<Episode>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:132:5
    |
132 |     async fn visit_episode(&mut self, mut episode: Episode) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:258:5
    |
258 |     async fn visit_movie_listing(&mut self, movie_listing: MovieListing) -> Result<Vec<Movie>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:262:5
    |
262 |     async fn visit_movie(&mut self, movie: Movie) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:266:5
    |
266 |     async fn visit_music_video(&mut self, music_video: MusicVideo) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:270:5
    |
270 |     async fn visit_concert(&mut self, concert: Concert) -> Result<Option<Self::T>> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/download/filter.rs:274:5
    |
274 |     async fn finish(self, input: Vec<Self::T>) -> Result<Self::Output> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/login/command.rs:20:5
   |
20 |     async fn execute(self, ctx: Context) -> Result<()> {
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
   --> crunchy-cli-core/src/search/command.rs:104:5
    |
104 |     async fn execute(self, ctx: Context) -> Result<()> {
    |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     |
    |     `async` because of this
    |
    = note: `async` trait functions are not currently supported
    = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:10:5
   |
10 |     async fn visit_series(&mut self, series: Series) -> Result<Vec<Season>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:11:5
   |
11 |     async fn visit_season(&mut self, season: Season) -> Result<Vec<Episode>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:12:5
   |
12 |     async fn visit_episode(&mut self, episode: Episode) -> Result<Option<Self::T>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:13:5
   |
13 |     async fn visit_movie_listing(&mut self, movie_listing: MovieListing) -> Result<Vec<Movie>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:14:5
   |
14 |     async fn visit_movie(&mut self, movie: Movie) -> Result<Option<Self::T>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:15:5
   |
15 |     async fn visit_music_video(&mut self, music_video: MusicVideo) -> Result<Option<Self::T>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:16:5
   |
16 |     async fn visit_concert(&mut self, concert: Concert) -> Result<Option<Self::T>>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:18:5
   |
18 |       async fn visit(mut self, media_collection: MediaCollection) -> Result<Self::Output>
   |       ^----
   |       |
   |  _____`async` because of this
   | |
19 | |     where
20 | |         Self: Send + Sized,
   | |___________________________^
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/utils/filter.rs:80:5
   |
80 |     async fn finish(self, input: Vec<Self::T>) -> Result<Self::Output>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

error[E0706]: functions in traits cannot be declared `async`
  --> crunchy-cli-core/src/lib.rs:31:5
   |
31 |     async fn execute(self, ctx: Context) -> Result<()>;
   |     -----^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |     |
   |     `async` because of this
   |
   = note: `async` trait functions are not currently supported
   = note: consider using the `async-trait` crate: https://crates.io/crates/async-trait
   = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information

For more information about this error, try `rustc --explain E0706`.
error: could not compile `crunchy-cli-core` (lib) due to 30 previous errors
warning: build failed, waiting for other jobs to finish...
```
